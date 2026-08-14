const router=require('express').Router()
const {createCheckout,cancelSubscription, upgradePlan,showUpgradablePlans,rechargeService,deleteAccount,managePaymentMethods }=require('../Controllers/paymentController')
const { auth } = require('../Middleware/authMiddleware')

router.post('/create-checkout',auth,createCheckout)
router.post('/toggle-renewal',cancelSubscription)
router.post('/upgrade-plan',upgradePlan)
router.get('/show-upgradable-plans',showUpgradablePlans)
router.get('/manage-payments',auth,managePaymentMethods)

router.post('/recharge-service',auth,rechargeService )
router.delete('/delete-account',auth,deleteAccount )
module.exports=router