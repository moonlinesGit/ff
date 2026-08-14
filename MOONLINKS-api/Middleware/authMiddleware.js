const jwt=require('jsonwebtoken')
const {redisClient}=require('../Utils/redis')
const db = require('../Utils/db')
const auth=async (req,res,next)=>{
    let token = req.headers['authorization']?.split(' ')[1]; 
    if (!token) {token = req.cookies?.auth_token;}
    if (!token) return res.status(401).json({ message: "No auth token" });
        try {
            const decoded = jwt.verify(token, process.env.JWT_SECRET);
            const { userId, sessionId } = decoded;
            if (!userId || !sessionId) {
              return res.status(401).json({ message: "Invalid token payload" });
            }
        
            // 3) Check session is active in Redis
            const sessionUserId = await redisClient.get(`session:${sessionId}`);
            if (!sessionUserId) {
              return res.status(401).json({ message: "Session expired or revoked" });
            }
        
            if (String(sessionUserId) !== String(userId)) {
              return res.status(401).json({ message: "Session mismatch" });
            }
        
            // 4) Attach user/session info for downstream use
            req.user = { id: userId, sessionId };

            db.query('UPDATE user_sessions SET last_active = NOW() WHERE user_id AND jwt_token = ?', [userId, token])
            next()
        } catch (error) {
            return res.status(401).json({message:`${error} invalid token`})
        }
}
module.exports = {auth}