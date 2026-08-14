const router=require('express').Router()
const {
getCatalogueSnapshot,getCatalogueAssets,publishCatalogue,getCatalogueForClient,setName,uploadImage,addAnalytics,getAnalytics,getAddOns,createCheckoutforAddOns,upgradeAddOn,
addDomain,checkDomain,removeDomain,getDomain
}=require('../Controllers/catalogueController')
const { auth } = require('../Middleware/authMiddleware')
const {auth2} =require('../Middleware/workspaceMiddleware')

router.get('/catalogue-client',getCatalogueForClient)
router.get('/snapshot',auth,auth2,getCatalogueSnapshot)
router.get('/assets',getCatalogueAssets)
router.post('/publish',
    auth,
    auth2,
    publishCatalogue)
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
    const multer = require('multer');
const upload = multer({ storage: multer.memoryStorage() });

router.post('/upload-image',auth, upload.single('file'),uploadImage)
module.exports=router