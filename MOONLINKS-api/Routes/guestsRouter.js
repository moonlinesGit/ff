const router=require('express').Router()
const {getAllServices,getHomeNews}=require('../Controllers/guestsController')

router.get('/services',getAllServices);
router.get('/home-news',getHomeNews);

module.exports=router