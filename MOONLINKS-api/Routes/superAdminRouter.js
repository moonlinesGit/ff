const router=require('express').Router()
const { superAdminAuth } = require('../Middleware/superAdminMiddleware');
const {
    login, logout,
    createRole, updateRole, getRoles,
    createCategory, getCategories,
    createService, updateService,
    createOrUpdateServicePlan,
    getServices, getServiceById
} = require('../Controllers/superAdminController');

router.post('/login', login);
router.post('/logout', superAdminAuth, logout);

/* router.post('/role', superAdminAuth, createRole);
router.put('/role', superAdminAuth, updateRole);
router.get('/roles', superAdminAuth, getRoles);

router.post('/category', superAdminAuth, createCategory);
router.get('/categories', superAdminAuth, getCategories);

router.post('/service', superAdminAuth, createService);
router.put('/service', superAdminAuth, updateService);
router.get('/services', superAdminAuth, getServices);
router.post('/service-plan', superAdminAuth, createOrUpdateServicePlan);
router.get('/service-plans', superAdminAuth, getServiceById);
 */
module.exports=router