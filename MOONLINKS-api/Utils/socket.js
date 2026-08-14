const {Server}=require('socket.io')

const userSockets=new Map()
let ioInstance = null;
function initSocket(server){
   ioInstance=new Server(server,{
       cors:{ methods:['GET','POST'],origin: '*',}
    })
ioInstance.on('connection',(socket)=>{
    console.log('new client connected: ',socket.id)

    socket.on('register_user',(userId)=>{
        userSockets.set(userId,socket.id)
        console.log(`User registered: ${userId} -> ${socket.id}`)
    })
    socket.on('disconnect',()=>{
      console.log("Client disconnected:", socket.id);
     
      for (const [userId, sId] of userSockets.entries()) {
        if (sId === socket.id) userSockets.delete(userId);
      }
    })
})

return {io:ioInstance, userSockets}
}
function getIO() {
  if (!ioInstance) throw new Error('Socket.io not initialized');
  return ioInstance;
}
module.exports={initSocket, userSockets,getIO}