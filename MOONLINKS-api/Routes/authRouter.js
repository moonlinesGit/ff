const router=require('express').Router()
const authController = require('../Controllers/authController');
const { auth } = require('../Middleware/authMiddleware');
router.get("/", (req, res) => {
  res.send("Auth API is working!");
});
router.post('/register', authController.register);
router.post('/verify-otp', authController.verifyOTP);
router.post('/login', authController.login);
router.post('/reset-pass-1', auth, authController.resetPass1);
router.post('/reset-pass-2', authController.resetPass2);
router.post('/reset-pass-3', authController.resetPass3);

router.post('/logout', auth, authController.logout);
router.post('/logout-all', auth, authController.logoutFromAll);
router.get('/me', auth, authController.getUserInfo);

module.exports=router