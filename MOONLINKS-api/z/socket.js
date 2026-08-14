const express = require('express');
const { createServer } = require('http');
const { Server } = require('socket.io');

const app = express();
const httpServer = createServer(app); // wrap Express in http server
const io = new Server(httpServer, {
  cors: { origin: '*' }
});
const chatIo=io.of('/chat')
chatIo.use(async(socket,next)=>{
    const token=socket.handshake.headers.token
    if(!token) return next(new Error('Unauthorized'))
    socket.data.username=username
    next()   
})
chatIo.on('connection', (socket) => {
  console.log('Client connected:', socket.id);

  socket.on('greet',(data)=>{
    socket.emit('greet_reply',{msg:`Welcome, ${data.username}!`})
  })

  socket.on('user_joined',(data)=>console.log(`${data.id}: Joined`))
  socket.on('user_left',(data)=>console.log(`${data.id}: Left`))
  socket.on('join_room',(data)=>{
    socket.join(data.roomId)
  })
  socket.on('room_message',(data)=>{
    socket.to(data.from).emit('room_message_reply',data.text)
  })
  socket.on('leave_room',(data)=>{socket.leave(data.roomId)})
  socket.on('save_message',async(data,callback)=>{
    if(data.text!=null){
        db.saveQuery(data.id,Date.now())
        callbackllback({'status':'ok','id':data.id})
    }else{
        callback({'status':'error','message':'Text is required'})
    }
  })

});

httpServer.listen(3000);


//middleware
