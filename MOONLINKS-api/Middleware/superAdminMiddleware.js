const jwt=require('jsonwebtoken')
const {redisClient}=require('../Utils/redis')
const superAdminAuth=async(req,res,next)=>{
    let token=req.headers['authorization']?.split(' ')[1]
    if(!token) token= req.cookies?.super_admin_token
    if(!token) return res.status(401).json({message:'token not found'})
    try {
        const decoded= jwt.verify(token, process.env.ADMIN_JWT)
        const {adminId, sessionId}= decoded
        const session=await redisClient.get(`super-admin:${sessionId}`)
        if(!session)return res.status(401).json({message:'session ended'})
        if(session!== token)return res.status(401).json({ message: "Session mismatch" })
        req.admin={adminId,sessionId}
        next()
    } catch (error) {
        return res.status(401).json({message:'invalid token'})
    }
}

module.exports={superAdminAuth}