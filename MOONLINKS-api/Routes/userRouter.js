const router=require('express').Router()
const { auth } = require('../Middleware/authMiddleware');

const {
  adminInv,
  cancelAdminInv,
  getAdminInv,
  getUserReq,
  acceptUserReq,
  rejectUserReq,
  userReq,
  getAdminReq,
  cancelUserReq,
  getUserInv,
  acceptUserInv,
  rejectUserInv,
  getAdminRoles,
  loadSubscribedServices 
} = require('../Controllers/userController');

router.get('/my-services',auth,loadSubscribedServices)
// Admin sending invitations / viewing them
router.get('/admin/roles', auth, getAdminRoles);
router.post('/admin/invite', auth, adminInv);
router.delete('/admin/invite', auth, cancelAdminInv);
router.get('/admin/invites', auth, getAdminInv);
router.get('/admin/requests', auth, getAdminReq);
router.post('/admin/request/accept', auth, acceptUserReq);
router.post('/admin/request/reject', auth, rejectUserReq);

// User sending requests / viewing invitations
router.post('/user/request', auth, userReq);
router.get('/user/requests', auth, getUserReq);
router.delete('/user/request', auth, cancelUserReq);
router.get('/user/invites', auth, getUserInv);
router.post('/user/invite/accept', auth, acceptUserInv);
router.post('/user/invite/reject', auth, rejectUserInv);


module.exports=router