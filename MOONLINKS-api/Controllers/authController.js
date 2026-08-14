const db=require('../Utils/db')
const bcrypt=require('bcrypt')
const jwt=require('jsonwebtoken')
const {generateOTP}=require('../Utils/otp')
const {redisClient}=require('../Utils/redis')
const crypto = require('crypto')
const { sendMail } = require('../Utils/mailer')
const { userSockets, getIO } = require('../Utils/socket')

const register=(req,res)=>{
    const {isEmail,name,cred,password}=req.body
    const salt=bcrypt.genSaltSync(10)
    const hash=bcrypt.hashSync(password,salt)
    const checkQuery='SELECT id,cred, verified FROM users WHERE cred=?'
    db.query(checkQuery,[cred],(err0,result0)=>{
        if(err0) return res.status(500).json({message:'there is an issue fetching users'})
        if(result0 && result0.length>0 && result0[0].verified==1) {return res.status(401).json({message:'this user already registered'})}
        const query=`
          INSERT INTO users (name, cred, password) 
          VALUES (?, ?, ?)
          ON DUPLICATE KEY UPDATE 
           name = VALUES(name),
           password = VALUES(password)
        `;
        db.query(query,[name,cred,hash],async (err,result)=>{
            if(err) return res.status(500).json({message:err})
            const userId = result0 && result0.length > 0 ? result0[0].id : result.insertId
            const existingOtp=await redisClient.get(`${userId}:otp:`)
            let otp=existingOtp || generateOTP()
            const verificationId = crypto.randomUUID()
            console.log('userId:', userId, 'otp:', otp, 'verificationId:', verificationId);
            await redisClient.set(`${userId}:otp:`, otp, { EX: 60 * 3 });
            await redisClient.set(`verify:${verificationId}`, userId, { EX: 60 * 3 });
            if(isEmail){
                //SMTP logic using cred
                await sendMail({
                    to: cred, 
                    subject: 'Verify your MOON LINKS account',
                    text: `Your verification code is ${otp}`,
                    html: `<div style="font-family: Arial, sans-serif; background:#f6f6f6; padding:20px;">
            <div style="max-width:500px; margin:auto; background:white; padding:20px; border-radius:10px;">
                <img 
                src="https://moonlinks.me/imgs/logo.png"
                alt="MOON LINKS"
                style="width:140px; margin-bottom:20px;"
                />
                <h2 style="color:#111;">MOON LINKS Verification</h2>
                
                <p>Hello ${name},</p>

                <p>Your verification code is:</p>

                <div style="
                    font-size:24px;
                    font-weight:bold;
                    letter-spacing:4px;
                    background:#f0f0f0;
                    padding:10px;
                    text-align:center;
                    border-radius:6px;
                ">
                    ${otp}
                </div>
                <hr>

                <p style="font-size:12px; color:rgb(141,32,155);">
                    If you did not request this, you can ignore this email.
                </p>

            </div>
        </div>`
                });
            }else{
                //twilio integrated SMS 
            }
            res.status(201).json({
                message:existingOtp?'new otp sent' : 'please verify',
                verificationId 
            })
        })
    })
}

const verifyOTP=async (req,res)=>{
    const {otp,deviceName,verificationId}=req.body
    const userId = await redisClient.get(`verify:${verificationId}`)
    if (!userId) return res.status(400).json({ message: 'Invalid or expired verification' })
    const savedOtp = await redisClient.get(`${userId}:otp:`)
    if(otp!=savedOtp) return res.status(400).json({message:'Invalid OTP'})
        const verifyQuery='UPDATE users SET verified=1 WHERE id=?'
        const addSessionQuery='INSERT INTO user_sessions (user_id, device_name, jwt_token) VALUES (?,?,?)'
        db.query(verifyQuery,[userId],(error)=>{
            if(error) return res.status(500).json({message:'error verifying please try again later'})
            const sessionId = crypto.randomUUID()
            const token = jwt.sign({ userId, sessionId }, process.env.JWT_SECRET)
            db.query(addSessionQuery,[userId,deviceName,token],async(error1)=>{
                if(error1) return res.status(500).json({message:error1})
                if (req.headers['x-client-type'] === 'app') {
                    res.status(201).json({
                        message: 'user registered',
                        token
                    });
                }else{
                    res.cookie("auth_token", token, {
                        httpOnly: true,
                        secure: false,
                        sameSite: "Lax",
                    });
                    res.status(201).json({ message: 'user registered',token });
                }
                await redisClient.set(`session:${sessionId}`,userId)
                await redisClient.del(`verify:${verificationId}`)
                await redisClient.del(`${userId}:otp:`)
            }) 
        })   
}

const login=(req,res)=>{
    const {cred, password,deviceName}=req.body
    const fetchQuery='SELECT id,cred,password,verified FROM users WHERE cred=?'
    db.query(fetchQuery,[cred],(error,result)=>{
        if(error) return res.status(500).json({message:'error accessing the database'})
        if(result.length===0) return res.status(404).json({message:'there is no registration on this account'})
        if(result[0].verified!=1) return res.status(400).json({message:'user must finish registration before accessing his account'})
        const isPassVerified=bcrypt.compareSync(password,result[0].password)
        if(!isPassVerified) return res.status(400).json({message:'username or password are not correct'})
        const addSessionQuery='INSERT INTO user_sessions (user_id, device_name, jwt_token) VALUES (?,?,?)'
        const userId=result[0].id
        const sessionId = crypto.randomUUID()
        const token = jwt.sign({ userId, sessionId }, process.env.JWT_SECRET)
        db.query(addSessionQuery,[userId,deviceName,token],async(error1)=>{
            if(error1) return res.status(500).json({message:error1})
            await redisClient.set(`session:${sessionId}`,userId)

            if (req.headers['x-client-type'] === 'app') {
                res.status(201).json({
                    message: 'user logged in',
                    token
                });
            } else {
                res.cookie("auth_token", token, {
                    httpOnly: true,
                    secure: false,
                    sameSite: "Lax",
                });
                
                res.status(201).json({ message: 'user logged in',token });
            }
            
        })
    })
}

const logout=(req,res)=>{
    const {id,sessionId}=req.user
    const token=req.cookies?.auth_token || req.headers['authorization']?.split(' ')[1]
    const deleteSessionQuery='DELETE FROM user_sessions WHERE user_id=? AND jwt_token=?'
    db.query(deleteSessionQuery,[id,token],async (error)=>{
        if(error) return res.status(500).json({message:'there were an issue in logging out'})
        await redisClient.del(`session:${sessionId}`)
        res.clearCookie('auth_token', { httpOnly: true, secure: true, sameSite: "Strict" })
        res.status(200).json({message:'logged out'})
    })
}

const logoutFromAll = async (req, res) => {
    const { password } = req.body;
    const { id } = req.user;
    try {
        const getPasswordQuery = 'SELECT password FROM users WHERE id=?';
        const [user] = await db.promise().query(getPasswordQuery, [id]);
        if (!user || !user[0]) return res.status(404).json({ message: 'User not found' });
        const hashedPass = user[0].password;
        const isPassSame = bcrypt.compareSync(password, hashedPass);
        if (!isPassSame) return res.status(401).json({ message: 'Incorrect password' });
        const getTokensQuery = 'SELECT jwt_token FROM user_sessions WHERE user_id=?';
        const [sessions] = await db.promise().query(getTokensQuery, [id]);
        for (const element of sessions) {
            try {
              const token = jwt.decode(element.jwt_token);
              const sessionId = token.sessionId;
              await redisClient.del(`session:${sessionId}`);
            } catch (err) {
                console.error('Redis delete error for session:', err);
            }
        }
        const logoutFromAllQuery = 'DELETE FROM user_sessions WHERE user_id=?';
        await db.promise().query(logoutFromAllQuery, [id]);

        res.status(200).json({ message: 'Logged out from all devices' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ message: 'There was an error logging out from all sessions' });
    }
};

const getUserInfo= async(req,res)=>{
    const id=req.user.id
    const [rows] = await db.promise().query(`
    SELECT 
        u.id AS user_id,
        u.name,
        u.cred,
        u.password,
        u.verified,
        u.stripe_customer_id,
        s.id AS session_id,
        s.device_name,
        s.jwt_token,
        s.last_active
    FROM users u
    LEFT JOIN user_sessions s ON s.user_id = u.id
    WHERE u.id = ?
    `, [id])
    if (rows.length === 0) return res.status(404).json({ message: 'User not found' });
    const user = {
        id: rows[0].user_id,   
        name: rows[0].name,
        cred: rows[0].cred,
        stripe_customer_id:rows[0].stripe_customer_id,
        verified: rows[0].verified,
        sessions: rows
            .filter(r => r.session_id)
            .map(r => ({
                session_id: r.session_id,
                device_name: r.device_name,
                jwt_token: r.jwt_token,
                last_active: r.last_active
            }))
    };
    res.status(200).json({ user });
}

const resetPass1=async(req,res)=>{
    const {isEmail,cred}=req.body
    let id= req.user?.id
    if(!id && cred){
        const [rows] = await db.promise().query('SELECT id FROM users WHERE cred=? AND verified=1', [cred]);
        if (!rows.length) return res.status(404).json({ message: 'No verified user found with this credential' });
        id = rows[0].id;
    }
    let existingOtp = await redisClient.get(`${id}:resetPassOtp:`)
    let otp = existingOtp || generateOTP()
    const resetId = crypto.randomUUID()
    await redisClient.set(`${id}:resetPassOtp:`, otp, 'EX', 60*3)
    await redisClient.set(`verifyResetPass:${resetId}`, id, 'EX', 60*3)
    if(isEmail){
        await sendMail({
           to: cred, 
           subject: 'Verify your account',
           text: `Your OTP is ${otp}`,
           html: `<p>Your OTP is <b>${otp}</b></p>`
        });
    }else{
        //twilio integrated SMS 
    }
    res.status(201).json({
        message:  existingOtp ? `OTP resent ${otp}, check your inbox` : `OTP generated ${otp}, please verify`,
        resetId 
    })
}

const resetPass2=async(req,res)=>{
    const {resetId,otp}=req.body
    const userId= await redisClient.get(`verifyResetPass:${resetId}`)
    const mainOTP=await redisClient.get(`${userId}:resetPassOtp:`)
    if(!userId || !mainOTP) return res.status(404).json({message:'you otp is expired send another one'})
    if(String(otp)!==String(mainOTP)) return res.status(400).json({message:'your otp doesnt match'})
    await redisClient.del(`verifyResetPass:${resetId}`)
    await redisClient.del(`${userId}:resetPassOtp:`)
    const resetToken= crypto.randomUUID()
    await redisClient.set(`resetToken:${resetToken}`,userId,'EX',60*5)
    res.status(201).json({message:'otp correct change password',resetToken})
}

const resetPass3=async(req,res)=>{
    const {newPass, resetToken}=req.body
    const userId = await redisClient.get(`resetToken:${resetToken}`);
    if (!userId) return res.status(400).json({ message: 'reset token invalid or expired' });
    const salt=await bcrypt.genSalt(10)
    const hashedPass=await bcrypt.hash(newPass,salt)
    const changeQuery='UPDATE users SET password=? WHERE id=?'
    await db.promise().query(changeQuery,[hashedPass,userId])
    await redisClient.del(`resetToken:${resetToken}`)
    const getTokensQuery = 'SELECT jwt_token FROM user_sessions WHERE user_id=?';
    const [sessions] = await db.promise().query(getTokensQuery, [userId]);
    for (const element of sessions) {
        try {
          const token = jwt.decode(element.jwt_token);
          if (token && token.sessionId) {
            await redisClient.del(`session:${token.sessionId}`);
          }
        } catch (err) {
            console.error('Redis delete error for session:', err);
        }
    }
    const logoutFromAllQuery = 'DELETE FROM user_sessions WHERE user_id=?';
    await db.promise().query(logoutFromAllQuery, [userId]);
    res.status(200).json({message:'password changed and logged out from prevoius sessions'})
}

module.exports={register,verifyOTP,login,logout,logoutFromAll,getUserInfo,resetPass1,resetPass2,resetPass3}