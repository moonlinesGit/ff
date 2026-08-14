const express= require('express')
const helmet=require('helmet')
const cors=require('cors')
const http = require("http")
const cookieParser = require('cookie-parser')
const {initSocket}=require('./Utils/socket')
require('dotenv').config()
const rateLimiter=require('express-rate-limit')
const app=express()
app.use(helmet())
app.use(cors(
  {origin: true,credentials: true}
))
/* const allowedOrigins = ['https://app.moonlinks.me'];

app.use(cors({
  origin: allowedOrigins,
  credentials: true, 
}));
 */
const webhookRoute=require('./Routes/webhook')
const menuAddOnWebhook=require('./Routes/menuAddOnWebhook')
//app.use('/api/webhook',webhookRoute)
app.use('/api/menuAddOnWebhook',menuAddOnWebhook)
app.use(express.json())
//socket
const server = http.createServer(app);
const { io, userSockets } = initSocket(server);
//--
const limiter= rateLimiter({
    windowMs:15*60*1000,
    max:100, 
    message:"Too many requests"
})
//app.use(limiter)
app.use((req, res, next) => {
  if (req.originalUrl.startsWith('/socket.io')) {
    return next();
  }
  limiter(req, res, next);
});
app.use(cookieParser())
//for image upload
const path = require('path');
app.use(
  '/menu_generator',
  express.static(path.join(__dirname, 'menu_generator'))
);
app.use(
  '/catalogue_generator',
  express.static(path.join(__dirname, 'catalogue_generator'))
);

const authRoute = require('./Routes/authRouter')
const adminRoute = require('./Routes/superAdminRouter')
const userRoute = require('./Routes/userRouter')
const newsletterRoute=require('./Routes/newsletterRouter')
const paymentRoute=require('./Routes/paymentRouter')
const guestsRoute=require('./Routes/guestsRouter')
const menuRoute=require('./Routes/menuRouter')
const catalogueRoute=require('./Routes/catalogueRouter')

app.use('/api/auth', authRoute)
app.use('/api/admin', adminRoute)
app.use('/api/user', userRoute)
app.use('/api/newsletter',newsletterRoute)
app.use('/api/payment',paymentRoute)
app.use('/api/guests',guestsRoute)
app.use('/api/menu',menuRoute)
app.use('/api/catalogue',catalogueRoute)

const PORT= process.env.PORT
server.listen(PORT,()=>console.log('server is connected to port: ',PORT))

const db = require('./Utils/db')
db.getConnection((err, connection) => {
  if (err) {
    console.error('❌ DB connection failed:', err);
  } else {
    console.log('✅ MySQL connected...');
    connection.release();
  }
});
app.get("/internal/build-info", (req, res) => {
  res.json({
    author: [72, 65, 68, 73, 45, 67, 72, 45, 83, 72],
    authorText:String.fromCharCode(...[72, 65, 68, 73, 45, 67, 72, 45, 83, 72]),
  });
});
app.get("/test-socket/:userId", (req, res) => {
  const userId = req.params.userId;

  const socketId = userSockets.get(userId);
  if (!socketId) return res.status(404).send("User not connected");

  io.to(socketId).emit("subscription_updated", {
    cartAction: "clear",
    subscribedServices: [
      { id: 1, name: "Test Service", end_date: "2026-01-01" },
    ],
  });

  res.send(`Event sent to user ${userId}`);
});