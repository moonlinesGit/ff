const db = require('../Utils/db');
const stripe=require('../Utils/stripe');
const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const { redisClient } = require('../Utils/redis');
const crypto = require('crypto');

/* --------------------- AUTH --------------------- */
const login = async (req, res) => {
    const { cred, password } = req.body;
    try {
        const [result] = await db.promise().query(
            'SELECT id, password FROM superadmins WHERE cred=?', 
            [cred]
        );
        if (!result || result.length === 0) 
            return res.status(404).json({ message: 'Could not find the user' });
        const adminId = result[0].id;
        const hashPass = result[0].password;
        if (!bcrypt.compareSync(password, hashPass))
            return res.status(401).json({ message: 'Wrong username or password' });
        const sessionId = crypto.randomUUID();
        const token = jwt.sign({ adminId, sessionId }, process.env.ADMIN_JWT, { expiresIn: '7d' });
        await redisClient.set(`super-admin:${sessionId}`, token, 'EX', 60*60*24*7);

        if (req.headers['x-client-type'] === 'app') {
            res.status(201).json({ message: 'Admin logged', token });
        } else {
            res.cookie("super_admin_token", token, { httpOnly: true, secure: true, sameSite: "Strict" });
            res.status(201).json({ message: 'Admin logged' });
        }
    } catch (error) {
        res.status(500).json({ message: 'Could not login', error });
    }
};

const logout = async (req, res) => {
    const { sessionId } = req.admin;
    const session = await redisClient.get(`super-admin:${sessionId}`);
    if (!session) return res.status(401).json({ message: 'Session not found' });
    await redisClient.del(`super-admin:${sessionId}`);
    res.clearCookie('super_admin_token', { httpOnly: true, secure: true, sameSite: "Strict" });
    res.status(201).json({ message: 'Logout successful' });
};

/* --------------------- ROLES --------------------- */
const createRole = async (req, res) => {
    const { code, name } = req.body;
    const [roles] = await db.promise().query('SELECT code FROM roles WHERE code=?', [code]);
    if (roles && roles.length > 0) return res.status(400).json({ message: 'Code already exists' });
    const [result] = await db.promise().query('INSERT INTO roles (code, name) VALUES (?, ?)', [code, name]);
    await db.promise().query(
        'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "create_role", ?)',
        [req.admin.adminId, JSON.stringify({ roleId: result.insertId, code, name })]
    );
    res.status(201).json({ message: 'Role added successfully' });
};

const updateRole = async (req, res) => {
    const { code, name } = req.body;
    const [roles] = await db.promise().query('SELECT id FROM roles WHERE code=?', [code]);
    if (!roles || roles.length === 0) return res.status(404).json({ message: 'Role not found' });
    const roleId = roles[0].id;
    await db.promise().query('UPDATE roles SET name=? WHERE code=?', [name, code]);
    await db.promise().query(
        'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "update_role", ?)',
        [req.admin.adminId, JSON.stringify({ roleId, code, newName: name })]
    );
    res.status(200).json({ message: 'Role updated successfully' });
};

const getRoles = async (req, res) => {
    try {
        const [roles] = await db.promise().query('SELECT * FROM roles');
        res.status(200).json({ message: 'Roles retrieved', roles });
    } catch (error) {
        res.status(500).json({ message: 'Failed to retrieve roles' });
    }
};

/* --------------------- CATEGORIES --------------------- */
const createCategory = async (req, res) => {
    const { name } = req.body;
    const [categories] = await db.promise().query('SELECT id FROM servicecategories WHERE name=?', [name]);
    if (categories && categories.length > 0) return res.status(400).json({ message: 'Category already exists' });
    const [result] = await db.promise().query('INSERT INTO servicecategories (name) VALUES (?)', [name]);
    await db.promise().query(
        'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "create_category", ?)',
        [req.admin.adminId, JSON.stringify({ categoryId: result.insertId, name })]
    );
    res.status(201).json({ message: 'Category added successfully' });
};

const getCategories = async (req, res) => {
    try {
        const [categories] = await db.promise().query('SELECT * FROM servicecategories');
        res.status(200).json({ message: 'Categories retrieved', categories });
    } catch (error) {
        res.status(500).json({ message: 'Failed to retrieve categories' });
    }
};

/* --------------------- SERVICES --------------------- */
const createService = async (req, res) => {
    const { code, name, serviceCategory,acceptsEmployees } = req.body
    let product
    try {
    const [services] = await db.promise().query('SELECT id FROM services WHERE code=?', [code]);
    if (services && services.length > 0) return res.status(400).json({ message: 'Service already exists' });
    product= await stripe.products.create({
        name:`${code} (${name})`,
    })
    const [service] = await db.promise().query('INSERT INTO services (code, name, stripe_product_id,accepts_employees) VALUES (?, ?, ?, ?)', [code, name, product.id, acceptsEmployees]);
    const serviceId = service.insertId;
    const [category] = await db.promise().query('SELECT id FROM servicecategories WHERE name=?', [serviceCategory]);
    if (!category || category.length === 0) return res.status(404).json({ message: 'Category not found' });
    const categoryId = category[0].id;
    await db.promise().query('INSERT INTO servicecategorymapping (service_id, category_id) VALUES (?, ?)', [serviceId, categoryId]);
    await db.promise().query(
        'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "create_service", ?)',
        [req.admin.adminId, JSON.stringify({ serviceId, code, name, categoryId })]
    );
    res.status(201).json({ message: 'Service created successfully', serviceId }); 
    } catch (error) {
        if (product?.id) {
            try {
                await stripe.products.del(product.id);
            } catch (stripeErr) {
                console.error("Stripe product cleanup failed:", stripeErr.message);
            }
        }
        res.status(400).json({ message: 'error: '+error}); 
    }
};

/* --------------------- Service Plans --------------------- */

const createServicePlan=async(req,res)=>{
    const {stripeServiceId}=req.params
    const {serviceId, name, type, durationType, price } = req.body
    let priceObj
    try {
        const [plans]=await db.promise().query(
            'SELECT service_id, name, plan_type, duration_type, is_active FROM service_plans WHERE service_id=? AND plan_type=? AND duration_type=?',
            [serviceId,type,durationType]
        )
        if(plans.length)return res.status(400).json({message:'this service plan already exists'})
        let interval
        switch(durationType){
            case 'month':
            case '6months':
                interval='month';break;
            case 'year':
                interval='year';break;
            default:
                return res.status(400).json({message:'invalid duration type'})
        }
        priceObj=await stripe.prices.create({
        unit_amount:price*100,
        currency:'usd',
        recurring:{
            interval:interval,
            interval_count:durationType==='6months'?6:1
        },
        product:stripeServiceId
        })
        await db.promise().query(
            'INSERT INTO service_plans (service_id, name, plan_type, price, duration_type, stripe_price_id) VALUES(?,?,?,?,?,?)',
            [serviceId,name,type,price,durationType,priceObj.id]
        )
        await db.promise().query(
        'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "create_service", ?)',
        [req.admin.adminId, JSON.stringify({ serviceId, name,price })]
        )
        res.status(201).json({
            message: 'Stripe product and price created successfully',
            productId: stripeServiceId,
            priceId: priceObj.id
        })
    } catch (error) {
        if (priceObj?.id) {
        try {
            await stripe.prices.del(priceObj.id);
        } catch (stripeErr) {
            console.error("Stripe cleanup failed:", stripeErr.message);
        }
        }
        return res.status(400).json({message:'error: '+error})
    }
}

const updateServicePlan=async(req,res)=>{
    const {stripeServiceId}=req.params
    const {serviceId, name, type, durationType, price } = req.body
    let priceObj
    try {
        const [plans]=await db.promise().query(
            'SELECT service_id, name, plan_type, duration_type, is_active FROM service_plans WHERE service_id=? AND plan_type=? AND duration_type=?',
            [serviceId,type,durationType]
        )
        if(plans.length==0)return res.status(400).json({message:'this service plan doesnt exist'})
        await db.promise().query(
            'UPDATE service_plans SET is_active=0 WHERE service_id=? AND plan_type=? AND duration_type=?',
            [serviceId, type, durationType]
        )
        let interval
        switch(durationType){
            case 'month':
            case '6months':
                interval='month';break;
            case 'year':
                interval='year';break;
            default:
                return res.status(400).json({message:'invalid duration type'})
        }
        priceObj=await stripe.prices.create({
        unit_amount:price*100,
        currency:'usd',
        recurring:{
            interval:interval,
            interval_count:durationType==='6months'?6:1
        },
        product:stripeServiceId
        })
        await db.promise().query(
            'INSERT INTO service_plans (service_id, name, plan_type, price, duration_type, stripe_price_id) VALUES(?,?,?,?,?,?)',
            [serviceId,name,type,price,durationType,priceObj.id]
        )
        await db.promise().query(
        'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "update_service", ?)',
        [req.admin.adminId, JSON.stringify({ serviceId, name,price })]
        )
        res.status(201).json({
            message: 'Stripe price and name updated successfully',
            productId: stripeServiceId,
            priceId: priceObj.id
        })
    } catch (error) {
        if (priceObj?.id) {
        try {
            await stripe.prices.del(priceObj.id); 
        } catch (stripeErr) {
            console.error("Stripe cleanup failed:", stripeErr.message);
        }
        }
        return res.status(400).json({message:'error: '+error})
    }
}
const deleteServicePlan=async(req,res)=>{
    const {serviceId, type, durationType } = req.body
    try {
        const [plans]=await db.promise().query(
            'SELECT service_id, name, plan_type, duration_type, is_active FROM service_plans WHERE service_id=? AND plan_type=? AND duration_type=?',
            [serviceId,type,durationType]
        )
        if(plans.length==0)return res.status(400).json({message:'this service plan doesnt exist'})
        await db.promise().query(
            'UPDATE service_plans SET is_active=0 WHERE service_id=? AND plan_type=? AND duration_type=?',
            [serviceId, type, durationType]
        )
        await db.promise().query(
        'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "delete_service", ?)',
        [req.admin.adminId, JSON.stringify({ serviceId})]
        )
        res.status(200).json({
            message: 'service plan deleted',
        })
    } catch (error) {
        return res.status(400).json({message:'error: '+error})
    }
}
/* --------------------- PACKAGES --------------------- */
const createPackage = async (req, res) => {
    const { name, planType, durationType, price, serviceIds } = req.body;
    let product, priceObj;
    try {
        // Check duplicate package
        const [exists] = await db.promise().query(
            'SELECT id FROM packages WHERE name=? AND plan_type=? AND duration_type=? AND is_active=1',
            [name, planType, durationType]
        );
        if (exists.length) return res.status(400).json({ message: 'Package already exists' });

        // Stripe product + price
        product = await stripe.products.create({ name: `${name} (package)` });
        let interval;
        switch (durationType) {
            case 'month': case '6months': interval = 'month'; break;
            case 'year': interval = 'year'; break;
            default: return res.status(400).json({ message: 'Invalid duration type' });
        }
        priceObj = await stripe.prices.create({
            unit_amount: price * 100,
            currency: 'usd',
            recurring: {
                interval,
                interval_count: durationType === '6months' ? 6 : 1
            },
            product: product.id
        });

        // Insert package
        const [pkg] = await db.promise().query(
            'INSERT INTO packages (name, plan_type, duration_type, price, stripe_product_id, stripe_price_id) VALUES (?,?,?,?,?,?)',
            [name, planType, durationType, price, product.id, priceObj.id]
        );
        const packageId = pkg.insertId;

        // Link services (validate first)
        if (serviceIds?.length) {
            for (let sId of serviceIds) {
                const [service] = await db.promise().query(
                    'SELECT id FROM services WHERE id=?',
                    [sId]
                );
                if (!service.length) {
                    return res.status(404).json({ message: `Service with id ${sId} not found` });
                }
            
                await db.promise().query(
                    'INSERT INTO package_services (package_id, service_id) VALUES (?,?)',
                    [packageId, sId]
                );
            }
        }


        // Log
        await db.promise().query(
            'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "create_package", ?)',
            [req.admin.adminId, JSON.stringify({ packageId, name, planType, durationType, price, serviceIds })]
        );

        res.status(201).json({ message: 'Package created successfully', packageId, priceId: priceObj.id });
    } catch (error) {
        if (priceObj?.id) {
            try { await stripe.prices.del(priceObj.id); } catch {}
        }
        if (product?.id) {
            try { await stripe.products.del(product.id); } catch {}
        }
        res.status(400).json({ message: 'error: ' + error.message });
    }
};

const updatePackage = async (req, res) => {
    const { packageId } = req.params;
    const { name, planType, durationType, price } = req.body;
    let priceObj;
    try {
        // Get existing package
        const [pkg] = await db.promise().query('SELECT * FROM packages WHERE id=? AND is_active=1', [packageId]);
        if (!pkg.length) return res.status(404).json({ message: 'Package not found' });
        const old = pkg[0];

        // Deactivate old
        await db.promise().query('UPDATE packages SET is_active=0 WHERE id=?', [packageId]);

        // Stripe new price
        let interval;
        switch (durationType) {
            case 'month': case '6months': interval = 'month'; break;
            case 'year': interval = 'year'; break;
            default: return res.status(400).json({ message: 'Invalid duration type' });
        }
        priceObj = await stripe.prices.create({
            unit_amount: price * 100,
            currency: 'usd',
            recurring: {
                interval,
                interval_count: durationType === '6months' ? 6 : 1
            },
            product: old.stripe_product_id
        });

        // Insert new package row
        const [newPkg] = await db.promise().query(
            'INSERT INTO packages (name, plan_type, duration_type, price, stripe_product_id, stripe_price_id) VALUES (?,?,?,?,?,?)',
            [name, planType, durationType, price, old.stripe_product_id, priceObj.id]
        );
        const newPackageId = newPkg.insertId;

        // Copy package_services
        const [services] = await db.promise().query('SELECT service_id FROM package_services WHERE package_id=?', [packageId]);
        for (let s of services) {
            await db.promise().query(
                'INSERT INTO package_services (package_id, service_id) VALUES (?,?)',
                [newPackageId, s.service_id]
            );
        }

        // Log
        await db.promise().query(
            'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "update_package", ?)',
            [req.admin.adminId, JSON.stringify({ oldPackageId: packageId, newPackageId, name, planType, durationType, price })]
        );

        res.status(201).json({ message: 'Package updated', packageId: newPackageId, priceId: priceObj.id });
    } catch (error) {
        if (priceObj?.id) {
            try { await stripe.prices.del(priceObj.id); } catch {}
        }
        res.status(400).json({ message: 'error: ' + error.message });
    }
};

const deletePackage = async (req, res) => {
    const { packageId } = req.params;
    try {
        const [pkg] = await db.promise().query('SELECT id FROM packages WHERE id=? AND is_active=1', [packageId]);
        if (!pkg.length) return res.status(404).json({ message: 'Package not found' });

        await db.promise().query('UPDATE packages SET is_active=0 WHERE id=?', [packageId]);

        // Log
        await db.promise().query(
            'INSERT INTO superadmin_logs (admin_id, action_type, details) VALUES (?, "delete_package", ?)',
            [req.admin.adminId, JSON.stringify({ packageId })]
        );

        res.status(200).json({ message: 'Package deleted' });
    } catch (error) {
        res.status(400).json({ message: 'error: ' + error.message });
    }
};

module.exports = {
    login, logout,
};
