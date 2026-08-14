const express=require('express')
const router = express.Router()
const {menuAddOnControllerWebhook}=require('../Controllers/webhookMenuAddOnsController')

router.post('/', express.raw({ type: 'application/json' }),menuAddOnControllerWebhook)

module.exports = router;