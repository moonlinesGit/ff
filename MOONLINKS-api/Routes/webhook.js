const express=require('express')
const router = express.Router()
const {stripeWebhook}=require('../Controllers/webhookController')

router.post('/', express.raw({ type: 'application/json' }),stripeWebhook)

module.exports = router;