const router=require('express').Router()

const {
subscribe,unsubscribe,broadcast
}=require('../Controllers/newsletterController')

router.post('/subscribe',subscribe)
router.post('/unsubscribe',unsubscribe)
router.post('/broadcast',broadcast)

module.exports=router