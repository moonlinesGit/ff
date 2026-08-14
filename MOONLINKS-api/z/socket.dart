import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  late IO.Socket socket;
  void connect() {
    socket = IO.io(
      'http://localhost:3000/chat',
      IO.OptionBuilder().setTransports(['websocket'])
      .setExtraHeaders({'token':socket.data.username})
      .build(),
    );
    socket.onConnect((username) => {
      print('Connected: ${socket.id}');
      socket.emit('greet',{socket.data.username});
      socket.broadcast.emit('user_joined',{'id':socket.id});
      socket.join(`user_${socket.data.username}`);
    });

    socket.on('greet_reply',(data)=>print(data['msg']));
  
    socket.emit('join_room',{'roomId':socket.data.username});
    socket.emit('room_message',{'text ':'this is a written text','from':socket.id});
    socket.on('room_message_reply',(data)=>print(data['text']));
    socket.emit('leave_room ',{'roomId':socket.data.username});
    const response=await socket.emitWithAck('save_message',{'id':socket.data.username,'text':'test text'});
    if(response.status=='ok'){
      print('saved');
    }else{
      print('error: unsaved: ${response.message}');
    }

    socket.onDisconnect((_) => {
      print('Disconnected');
      socket.broadcast.emit('user_left',{'id':socket.id})

    });
  }
}
