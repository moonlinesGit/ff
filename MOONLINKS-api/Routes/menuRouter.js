const router=require('express').Router()
const {
getMenuSnapshot,getMenuAssets,publishMenu,getMenuForClient,setName,uploadImage,addAnalytics,getAnalytics,getAddOns,createCheckoutforAddOns,upgradeAddOn,
addDomain,checkDomain,removeDomain,getDomain, clientReview
}=require('../Controllers/menuController')
const { auth } = require('../Middleware/authMiddleware')
const {auth2} =require('../Middleware/workspaceMiddleware')

router.get('/menu-client',getMenuForClient)
router.get('/snapshot',auth,auth2,getMenuSnapshot)
router.get('/assets',getMenuAssets)
router.post('/publish',
    auth,
    auth2,
    publishMenu)
router.post('/set-name',
    auth,
    //auth2,
    setName)
router.post('/analytics',addAnalytics)
router.get('/analytics',auth,getAnalytics)
//domain
router.post('/add-domain',auth,addDomain)
router.post('/check-domain',auth,checkDomain)
router.post('/remove-domain',auth,removeDomain)
router.get('/list-domain',auth,getDomain)

router.get('/add-ons',auth,getAddOns)
router.post('/add-ons-checkout',auth,createCheckoutforAddOns)
router.post('/add-ons-upgrade',auth,upgradeAddOn)

router.post('/client-review',clientReview)

const multer = require('multer');
const upload = multer({ storage: multer.memoryStorage() });

router.post('/upload-image',auth, upload.single('file'),uploadImage)
module.exports=router