const db=require('../Utils/db')
const { sendMail } = require('../Utils/mailer')

const subscribe=async(req,res)=>{
    const {email}=req.body
    const checkMailQuery='SELECT email FROM newsletter WHERE email=?'
    const addMailQuery='INSERT INTO newsletter (email) VALUES(?)'
    let result
    try {
        [result]=await db.promise().query(checkMailQuery,[email])
        if(result.length>0) return res.status(400).json({message:'email already subscribed'})
        await db.promise().query(addMailQuery,[email])
        res.status(200).json({message:'email added successfully'})
        } catch (error) {
        return res.status(400).json({message:'error: '+error})
    }
}   

const unsubscribe=async(req,res)=>{
    const {email}=req.body
    const checkMailQuery='SELECT email FROM newsletter WHERE email=?'
    const addMailQuery='DELETE FROM newsletter WHERE email=?'
    let result
    try {
        [result]=await db.promise().query(checkMailQuery,[email])
        if(result.length==0) return res.status(400).json({message:'email not subscribed'})
        await db.promise().query(addMailQuery,[email])
        res.status(200).json({message:'email removed successfully'})
        } catch (error) {
        return res.status(400).json({message:'error: '+error})
    }
}

//for better scalability we link this with mailgun 
const broadcast=async(req,res)=>{
    const {subject,text,html}=req.body
    let results
    const searchQuery='SELECT email FROM newsletter'
    try {
        [results]=await db.promise().query(searchQuery)
    } catch (error) {
        return res.status(400).json({message:'error: '+error})
    }
    await Promise.all(results.map(row => sendMail({
        to: row.email,
        subject,
        text,
        html
    })))
    res.status(200).json({message:'sent to all subscribed users'})
}

module.exports={subscribe,unsubscribe,broadcast}