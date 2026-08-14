const menuDb = require('../Utils/menuDb')
const db = require('../Utils/db')
const stripe = require('../Utils/stripe')
const { sendMail } = require('../Utils/mailer')

const getMenuSnapshot = async (req, res) => {
    const userId = req.user.id;

    const menuQuery = 'SELECT uuid, name FROM menu WHERE user_id=?';
    const snapshotQuery =
        'SELECT * FROM menu_snapshots WHERE menu_uuid=? ORDER BY version DESC LIMIT 1';
    const { subscribedServiceId } = req.query
    try {
        const [menus] = await menuDb.promise().query(menuQuery, [userId]);
        const [features] = await db.promise().query(
            `SELECT feature_key, feature_value FROM servicefeatures WHERE service_id=(SELECT service_id FROM subscribedservices WHERE id=?)`,
            [subscribedServiceId])

        // User has no menu yet → valid state
        if (menus.length === 0) {
            return res.status(200).json({
                snapshot: null,
                isNew: true,
                reason: 'no_menu',
                features: features,
                name: ''
            });
        }

        const menuUuid = menus[0].uuid;
        const name = menus[0].name;

        const [snapshots] = await menuDb.promise().query(snapshotQuery, [menuUuid]);

        // User has menu but no snapshot yet → valid state
        if (snapshots.length === 0) {
            return res.status(200).json({
                snapshot: null,
                isNew: true,
                reason: 'no_snapshot',
                features: features,
                name: name
            });
        }

        // Snapshot exists
        return res.status(200).json({
            snapshot: snapshots[0],
            isNew: false,
            features: features,
            name: name
        });

    } catch (error) {
        console.error(error);
        return res.status(500).json({
            message: 'Failed to retrieve menu snapshot',
        });
    }
};

const setName = async (req, res) => {
    const userId = req.user.id
    const { name } = req.body
    const setNameQuery = 'UPDATE menu SET name=? WHERE user_id=?'
    const searchNameQuery = 'SELECT name_lower FROM menu WHERE name_lower=?'
    try {
        const [searchedName] = await menuDb.promise().query(searchNameQuery, [name.toLowerCase()])
        if (searchedName.length > 0) return res.status(400).json({ message: 'Name Not Available' })
        await menuDb.promise().query(setNameQuery, [name, userId])
        res.status(200).json({ message: 'Name Changed Successfuly!' })
    } catch (error) {
        if (error.code === 'ER_DUP_ENTRY') {
            return res.status(400).json({ message: 'Name Not Available' })
        }
        return res.status(400).json({ message: 'error searching for names' })
    }
}


const getMenuAssets = async (req, res) => {
    const query = 'SELECT * FROM assets'
    try {
        const [assets] = await menuDb.promise().query(query)
        if (assets.length === 0) return res.status(404).json({ message: 'no assets found' })
        res.status(200).json({ assets })
    } catch (error) {
        return res.status(400).json({ message: 'couldnt get menu assets' })
    }
}
const publishMenu = async (req, res) => {
    const userId = req.user.id
    const payload = req.body.payload;
    const { subscribedServiceId } = req.query
    console.log(payload)
    if (!payload) return res.status(400).json({ message: 'payload missing' })
    const menuQuery = 'SELECT uuid, image_counter FROM menu WHERE user_id=?'
    const searchQuery = 'SELECT MAX(version) as lastVersion FROM menu_snapshots WHERE menu_uuid=?'
    const publishSnapshotQuery = 'INSERT INTO menu_snapshots (uuid, menu_uuid, version, payload) VALUES (?, ?, ?, ?)'
    const publishMenuQuery = `UPDATE menu
                            SET 
                              status = 'published',
                              logo=COALESCE(?,logo),
                              design = COALESCE(?, design),
                              main_lang = COALESCE(?, main_lang),
                              currency = COALESCE(?, currency)
                            WHERE uuid = ? AND user_id = ?`
    const cleanupQuery = `
                        DELETE ms FROM menu_snapshots ms
                        JOIN (SELECT menu_uuid, MAX(version) as maxVersion FROM menu_snapshots WHERE menu_uuid=? ) t
                        ON ms.menu_uuid = t.menu_uuid
                        WHERE ms.version < t.maxVersion - 1`
    const connection = await menuDb.promise().getConnection()
    try {
        await connection.beginTransaction()
        const [results] = await connection.query(menuQuery, [userId])
        if (results.length == 0) return res.status(404).json({ message: 'user doesnt have menu subscription' })
        const menuId = results[0].uuid
        const [snapshots] = await connection.query(searchQuery, [menuId])
        let lastVersion = snapshots[0].lastVersion ? snapshots[0].lastVersion : 0
        const newVersion = lastVersion + 1
        const { v4: uuidv4 } = await import('uuid');
        const snapUuid = uuidv4()
        const customSnapUuid = `snap-${snapUuid}`
        await connection.query(publishSnapshotQuery, [customSnapUuid, menuId, newVersion, JSON.stringify(payload)])
        await connection.query(cleanupQuery, [menuId, menuId])
        await connection.query(publishMenuQuery, [payload.logo, JSON.stringify(payload.design), payload.main_lang, payload.currency, menuId, userId])
        await addToQueryFct(menuId, connection, payload)
        await checkFeatureAccess(menuId, connection, payload, subscribedServiceId)
        await connection.commit()
        res.status(200).json({
            message: 'menu successfully published',
            version: newVersion
        })

    } catch (error) {
        console.error('PUBLISH FAILED:', error);
        await connection.rollback();
        return res.status(500).json({
            message: 'publish failed',
            error: error.message
        });
    } finally {
        connection.release()
    }
}

const addToQueryFct = async (id, connection, payload) => {
    await connection.query('DELETE FROM categories WHERE menu_uuid=?', [id])
    for (const category of payload.categories) {
        let categoryUuid = category.uuid
        await connection.query('INSERT INTO categories (uuid,menu_uuid,title,icon_key,image_url) VALUES (?,?,?,?,?)', [categoryUuid, id, category.title, category.iconKey, category.imageUrl])
        for (const subcategory of category.subcategories) {
            let subCategoryUuid = subcategory.uuid
            await connection.query('INSERT INTO subcategories (uuid,category_uuid,title) VALUES (?,?,?)', [subCategoryUuid, categoryUuid, subcategory.title])
            for (const item of subcategory.items) {
                let itemUuid = item.uuid
                await connection.query('INSERT INTO items (uuid,subcategory_uuid,title,description,main_image_url,badges,is_active,display_order) VALUES(?,?,?,?,?,?,?,?)',
                    [itemUuid, subCategoryUuid, item.title, item.description, item.mainImageUrl, JSON.stringify(item.badges), item.is_active, item.display_order]
                )
                const imagePromises = (item.itemImages || []).map(image =>
                    connection.query(
                        'INSERT INTO item_images (item_uuid,url,alt) VALUES (?,?,?)',
                        [itemUuid, image.url, image.alt]
                    )
                );
                const pricePromises = (item.itemPrices || []).map(price =>
                    connection.query(
                        'INSERT INTO item_prices (item_uuid,label,amount,currency) VALUES (?,?,?,?)',
                        [itemUuid, price.label, price.amount, price.currency]
                    )
                );
                const typePromises = (item.itemTypes || []).map(type => {
                    let itemTypeUuid = type.uuid
                    return connection.query(
                        'INSERT INTO item_types (uuid,item_uuid,name) VALUES (?,?,?)',
                        [itemTypeUuid, itemUuid, type.name]
                    )
                }
                );
                await Promise.all([...imagePromises, ...pricePromises, ...typePromises]);
            }
        }
    }
}

const getFeatures = async (subServiceId, payload) => {
    const [subscribedRows] = await db.promise().query(
        'SELECT service_id FROM subscribedservices WHERE id = ?',
        [subServiceId]
    );

    if (subscribedRows.length === 0) return [];

    const mainServiceId = subscribedRows[0].service_id;

    const [features] = await db.promise().query(
        'SELECT feature_key, feature_value FROM servicefeatures WHERE service_id = ?',
        [mainServiceId]
    );
    const counter = countPayloadImages(payload)
    const totalImageFeature = features.find(f => f.feature_key === 'total_image');

    if (totalImageFeature && counter > totalImageFeature.feature_value) {
        throw new Error(`You cannot have more than ${totalImageFeature.feature_value} images. Payload has ${counter}.`);
    }
    return features;
};

const checkFeatureAccess = async (id, connection, payloadFeatures, subServiceId) => {
    const openedFeature = await getFeatures(subServiceId, payloadFeatures)
    const featureMap = {};
    for (const f of openedFeature) {
        featureMap[f.feature_key] = f.feature_value;
    }
    if (payloadFeatures.feedback && featureMap.feedback_enabled !== undefined) {
        const feedbackEnabled = payloadFeatures.feedback;
        await connection.query(
            'INSERT INTO menu_features (menu_uuid,feedback_enabled) VALUES(?,?) ON DUPLICATE KEY UPDATE feedback_enabled=VALUES(feedback_enabled)',
            [id, feedbackEnabled]
        );
    }

    // Open-close
    if (payloadFeatures.openclose?.hours) {
        const hoursJson = JSON.stringify(payloadFeatures.openclose.hours);

        await connection.query(
            `
        INSERT INTO menu_features (menu_uuid, openclose_hours)
        VALUES (?, ?)
        ON DUPLICATE KEY UPDATE openclose_hours = VALUES(openclose_hours)
        `,
            [id, hoursJson]
        );
    }

    // Country branch
    if (payloadFeatures['country-branch']?.enabled && featureMap.country_branch_enabled !== undefined) {
        const [menuFeatureIdQuery] = await connection.query('SELECT id FROM menu_features WHERE menu_uuid=?', [id])
        const menuFeatureId = menuFeatureIdQuery[0].id;
        await connection.query('DELETE FROM menu_country_branches WHERE menu_feature_id=?', [menuFeatureId]);

        for (const cb of payloadFeatures['country-branch'].countries || []) {
            for (const branch of cb.branches) {
                await connection.query(
                    'INSERT INTO menu_country_branches (menu_feature_id,country,branch_name,branch_link) VALUES(?,?,?,?)',
                    [menuFeatureId, cb.country_name, branch.branch_name, branch.branch_link]
                );
            }
        }
    }

    // Social media
    if (payloadFeatures.social_media?.enabled && featureMap.social_media !== undefined &&
        (featureMap.social_media === -1 || featureMap.social_media >= (payloadFeatures.social_media.media?.length || 0))) {


        const [menuFeatureIdQuery] = await connection.query('SELECT id FROM menu_features WHERE menu_uuid=?', [id]);
        const menuFeatureId = menuFeatureIdQuery[0].id;
        await connection.query('DELETE FROM menu_social_media WHERE menu_feature_id=?', [menuFeatureId]);
        for (const media of payloadFeatures.social_media.media || []) {
            await connection.query(
                'INSERT INTO menu_social_media (menu_feature_id,platform,url) VALUES(?,?,?)',
                [menuFeatureId, media.icon, media.url]
            );
        }
    }

    /* if(payloadFeatures.languages?.length>1 && featureMap.language !== undefined){
        const result= willTranslate(payloadFeatures)
        if(result){
            const translatedPayload=translateLang(payloadFeatures)
        }
    } */
}
/* const willTranslate=async(newPayload)=>{
    const oldSnapshot=await getMenuSnapshot()
    const oldPayload=oldSnapshot['snapshot']
    if(newPayload['languages']==oldPayload['languages'] && newPayload['categories']==oldPayload['categories']){
        return false
    }
    else{
        return true;
    }
}
const translateLang=async(newPayload)=>{
    const defaultLang=newPayload.languages.lang0.name
    const langToTranslateTo=newPayload.languages.map((el,index)=> {if(index>0) return el.name}).toList()
    const customText={}
    const categoryCustom=newPayload.categories.map((cat)=>{return {cat.uuid:{"title":cat.title}}})
} */
const countPayloadImages = (payload) => {
    let imageCount = 0;
    if (payload.categories) {
        for (const category of payload.categories) {
            if (category.imageUrl) imageCount++;
            if (category.subcategories) {
                for (const subcategory of category.subcategories) {
                    if (subcategory.items) {
                        for (const item of subcategory.items) {
                            if (item.mainImageUrl) {
                                imageCount++;
                                if (item.itemImages) {
                                    for (const image of item.itemImages) {
                                        if (image.url) imageCount++;
                                    }
                                }
                            }

                        }
                    }
                }
            }
        }
    }
    return imageCount;
};


const sharp = require("sharp");
const fs = require('fs');
const path = require('path');

const uploadImage = async (req, res) => {
    try {
        const file = req.file;
        const userId = req.user.id;

        if (!file || !userId) {
            return res.status(400).json({ error: 'File and email are required' });
        }

        // Create folder path
        const clientFolder = path.join(
            __dirname,
            '..',
            'menu_generator',
            'clients',
            userId.toString()
        );
        if (!fs.existsSync(clientFolder)) {
            fs.mkdirSync(clientFolder, { recursive: true });
        }

        // Generate unique filename
        const originalName = file.originalname.split('.')[0];
        const fileName = `${originalName}-${Date.now()}-${Math.floor(Math.random() * 10000)}.webp`;
        const filePath = path.join(clientFolder, fileName);

        const MAX_SIZE_BYTES = 4 * 1024 * 1024;

        let quality = 85;
        let resizeWidth = 600;

        if (file.size > MAX_SIZE_BYTES) {
            quality = 65;
            resizeWidth = 800;
        }
        await sharp(file.buffer)
            .resize(resizeWidth)
            .webp({ quality })
            .toFile(filePath);

        // Return relative or absolute URL
        const url = `/menu_generator/clients/${userId.toString()}/${fileName}`;

        return res.json({ url });
    } catch (err) {
        console.error('Upload Error:', err);
        return res.status(500).json({ error: 'Could not upload image' });
    }
};

const getMenuForClient = async (req, res) => {
    /*  const origin = req.headers.origin;
    if (!origin) {
        return res.status(400).json({ message: 'Missing Origin header' });
    }
    const hostname = new URL(origin).hostname;
    */
    const hostname = req.headers.host;
    if (!req.headers.host) {
        return res.status(400).json({ message: 'Missing Host header' });
    }
    let host = hostname.split(':')[0].toLowerCase();
    if (host.startsWith('www.')) {
        host = host.replace('www.', '');
    }
    let uuid;
    try {
        if (host.endsWith('menu.moonlinks.me')) {
            const parts = host.split('.');
            const subdomain = parts.length > 3 ? parts[0] : null;
            if (!subdomain) {
                return res.status(400).json({ message: 'Invalid subdomain' });
                //add a custom menu payload
            }
            const [menuRows] = await menuDb.promise().query(
                'SELECT uuid FROM menu WHERE name_lower = ?',
                [subdomain]
            );

            if (!menuRows.length) {
                return res.status(404).json({ message: 'Menu not found' });
            }
            uuid = menuRows[0].uuid
        }
        else {
            const [domainName] = await menuDb.promise().query('SELECT menu_uuid FROM menu_domains WHERE domain = ? LIMIT 1', [host])
            if (!domainName.length) {
                return res.status(404).json({ message: 'Domain not added' })
            }
            uuid = domainName[0].menu_uuid
        }

        const [snapshotRows] = await menuDb.promise().query(
            'SELECT payload FROM menu_snapshots WHERE menu_uuid = ? ORDER BY version DESC LIMIT 1',
            [uuid]
        );

        if (!snapshotRows.length) {
            return res.status(404).json({ message: 'No snapshot available for this menu' });
        }

        res.json({ payload: JSON.parse(snapshotRows[0].payload) });

    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Could not read snapshots for this domain' });
    }
};
const axios = require("axios");

const CLOUDFLARE_API = "https://api.cloudflare.com/client/v4";

const cfHeaders = {
    Authorization: `Bearer ${process.env.CLOUDFLARE_API_TOKEN}`,
    "Content-Type": "application/json",
};
const addDomain = async (req, res) => {
    const userId = req.user.id;
    let { domain } = req.body;

    if (!domain) {
        return res.status(400).json({ message: 'Domain is required' });
    }

    domain = domain
        .toLowerCase()
        .replace(/^https?:\/\//, '')
        .replace(/^www\./, '')
        .split('/')[0];

    try {
        console.log("🚀 ADD DOMAIN START:", domain);

        // 1. Get menu
        const [menu] = await menuDb.promise().query(
            'SELECT uuid FROM menu WHERE user_id=?',
            [userId]
        );

        if (!menu.length) {
            return res.status(404).json({ message: 'No Menu Linked to User' });
        }

        const menuUuid = menu[0].uuid;
        console.log("✅ MENU UUID:", menuUuid);

        // 2. Create Cloudflare zone
        console.log("🌐 Creating Cloudflare zone...");

        let zoneResp;
        try {
            zoneResp = await axios.post(
                `${CLOUDFLARE_API}/zones`,
                { name: domain, jump_start: false },
                { headers: cfHeaders }
            );
        } catch (err) {
            console.error("❌ Cloudflare request failed:", err.response?.data || err.message);
            return res.status(500).json({
                message: "Cloudflare request failed",
                error: err.response?.data || err.message
            });
        }

        console.log("📦 CF RESPONSE:", zoneResp.data);

        if (!zoneResp.data?.success) {
            return res.status(400).json({
                message: "Cloudflare zone creation failed",
                error: zoneResp.data?.errors || zoneResp.data
            });
        }

        const zone = zoneResp.data.result;

        if (!zone?.id) {
            return res.status(400).json({
                message: "Invalid Cloudflare zone response",
                raw: zoneResp.data
            });
        }

        const zoneId = zone.id;
        const nameservers = zone.name_servers || [];

        if (nameservers.length < 2) {
            return res.status(400).json({
                message: "Cloudflare did not return nameservers",
                zone
            });
        }

        console.log("🧠 Zone ID:", zoneId);
        console.log("📡 Nameservers:", nameservers);

        // 3. DNS records
        try {
            await axios.post(
                `${CLOUDFLARE_API}/zones/${zoneId}/dns_records`,
                {
                    type: "CNAME",
                    name: "www",
                    content: "menu.moonlinks.me",
                    ttl: 3600,
                    proxied: true,
                },
                { headers: cfHeaders }
            );

            await axios.post(
                `${CLOUDFLARE_API}/zones/${zoneId}/dns_records`,
                {
                    type: "CNAME",
                    name: "@",
                    content: "menu.moonlinks.me",//"www." + domain
                    ttl: 3600,
                    proxied: true,
                },
                { headers: cfHeaders }
            );

        } catch (err) {
            console.error("❌ DNS creation failed:", err.response?.data || err.message);
            return res.status(500).json({
                message: "DNS record creation failed",
                error: err.response?.data || err.message
            });
        }
        console.log(`${domain} + ${menuUuid} + ${zoneId} + ${nameservers}`)
        // 4. DB insert
        await menuDb.promise().query(
            `INSERT INTO menu_domains 
            (domain, menu_uuid, status, cloudflare_zone_id, ns1, ns2) 
            VALUES (?, ?, ?, ?, ?, ?)`,
            [domain, menuUuid, 'pending', zoneId, nameservers[0], nameservers[1]]
        );

        console.log("✅ DOMAIN SAVED IN DB");

        // 5. Response
        res.status(200).json({
            message: "Domain added successfully",
            domain,
            status: "pending",
            created_at: new Date(),
            nameservers,
            instructions: "Change your nameservers at your domain provider"
        });

    } catch (error) {
        console.error("🔥 ADD DOMAIN ERROR:", error);

        if (error.code === 'ER_DUP_ENTRY') {
            return res.status(400).json({ message: 'Domain already in use' });
        }

        return res.status(500).json({
            message: "Error adding domain",
            error: error.message
        });
    }
};
const dns = require('dns').promises;
const checkDomain = async (req, res) => {
    const userId = req.user.id;
    let { domain } = req.body
    try {
        if (!domain) {
            return res.status(400).json({ message: 'Domain is required' });
        }
        domain = domain.toLowerCase()
            .replace(/^https?:\/\//, '')
            .replace(/^www\./, '')
            .split('/')[0];
        const [menu] = await menuDb.promise().query('SELECT uuid FROM menu WHERE user_id=?', [userId])
        if (!menu.length) { return res.status(200).json({ message: 'No Menu Linked to User' }) }
        const menuUuid = menu[0].uuid
        const [domains] = await menuDb.promise().query('SELECT status FROM menu_domains WHERE domain=? AND menu_uuid= ?', [domain, menuUuid])
        if (!domains.length) {
            return res.status(200).json({ message: "no domain linked to this user" })
        }
        let cname
        try {
            cname = await dns.resolveCname(domain)
        } catch (error) {
            return res.status(200).json({ message: "No CNAME record found" })
        }
        const isValid = cname.includes("menu.moonlinks.me");
        if (!isValid) {
            return res.status(200).json({
                message: 'Domain not pointing to our server yet!',
                status: 'pending'
            });
        }
        await menuDb.promise().query(
            'UPDATE menu_domains SET status="active" WHERE domain=? AND menu_uuid= ?',
            [domain, menuUuid]
        );

        res.status(200).json({ message: 'Domain verified and activated', status: 'active' });
    } catch (error) {
        return res.status(200).json({ message: 'error checking domains' })
    }
}
const removeDomain = async (req, res) => {
    const userId = req.user.id;
    let { domain } = req.body
    try {
        if (!domain) {
            return res.status(400).json({ message: 'Domain is required' });
        }
        domain = domain.toLowerCase()
            .replace(/^https?:\/\//, '')
            .replace(/^www\./, '')
            .split('/')[0];
        const [menu] = await menuDb.promise().query('SELECT uuid FROM menu WHERE user_id=?', [userId])
        if (!menu.length) { return res.status(404).json({ message: 'No Menu Linked to User' }) }
        const menuUuid = menu[0].uuid
        const [rows] = await menuDb.promise().query(
            "SELECT cloudflare_zone_id FROM menu_domains WHERE menu_uuid=? AND domain=?",
            [menuUuid, domain]
        );
        if (!rows.length) {
            return res.status(200).json({ message: "Domain not found" });
        }
        const zoneId = rows[0].cloudflare_zone_id;
        if (zoneId) {
            await axios.delete(`${CLOUDFLARE_API}/zones/${zoneId}`, {
                headers: cfHeaders,
            });
        }
        await menuDb.promise().query('DELETE FROM menu_domains WHERE menu_uuid=? AND domain= ?', [menuUuid, domain])
        res.status(200).json({ message: 'domain deleted successfully', deleted: true })
    } catch (error) {
        return res.status(400).json({ message: "Couldnt remove this domain" })
    }
}
const getDomain = async (req, res) => {
    const userId = req.user.id;
    try {
        const [menu] = await menuDb.promise().query('SELECT uuid FROM menu WHERE user_id=?', [userId])
        if (!menu.length) { return res.status(404).json({ message: 'No Menu Linked to User' }) }
        const menuUuid = menu[0].uuid
        const [info] = await menuDb.promise().query('SELECT * FROM menu_domains WHERE menu_uuid=?', [menuUuid])
        if (!info.length) {
            return res.status(200).json({ message: 'No Domain Found', info: null })
        }
        res.status(200).json({ message: 'domain found', info: info[0] })
    } catch (error) {
        return res.status(400).json({ message: "Couldnt remove this domain now" })
    }
}


const getAddOns = async (req, res) => {
    const userId = req.user.id;
    try {
        const [menu] = await menuDb.promise().query('SELECT uuid FROM menu WHERE user_id=?', [userId])
        if (menu == null || menu.length == 0) { return res.status(404).json({ message: 'No Menu Linked to User' }) }
        const menuUuid = menu[0].uuid
        const [addOns] = await menuDb.promise().query('SELECT ends_at,quantity,status,stripe_payment_intent FROM add_ons WHERE menu_id=? AND addon_type="images"', [menuUuid])

        if (!addOns || addOns.length === 0) {
            return res.status(200).json({ message: 'successfully read', data: { quantity: 0 } });
        }
        res.status(200).json({ message: 'successfully read', data: addOns[0] });
    } catch (error) {
        return res.status(400).json({ message: 'error getting add ons' })
    }
}
//if 1st time
const createCheckoutforAddOns = async (req, res) => {
    const userId = req.user.id;
    const { quantity } = req.body
    console.log(quantity)
    try {
        const [userQuery] = await db.promise().query('SELECT cred, stripe_customer_id FROM users WHERE id=?', [userId])
        if (userQuery.length == 0 || !userQuery) { return res.status(404).json({ message: 'email not found' }) }
        const email = userQuery[0].cred;
        const stripeCustomerId = userQuery[0].stripe_customer_id;
        const sessionConfig = {
            mode: 'subscription',
            line_items: [{
                price: process.env.MENU_ADDON_PRICE_ID,
                quantity: Number(quantity)
            }],
            success_url: "https://moonlinks.me/success",
            cancel_url: "https://moonlinks.me/cancel",
            metadata: {
                type: 'menu_addon',
                userId,
                addonQuantity: quantity
            }
        }
        if (stripeCustomerId) {
            sessionConfig.customer = stripeCustomerId;
        } else {
            sessionConfig.customer_email = email;
        }
        const session = await stripe.checkout.sessions.create(sessionConfig)
        console.log(session)
        res.json({ url: session.url })
    } catch (error) {
        console.log(error)
        return res.status(400).json({ message: 'couldnt create the checkout session' })
    }
}

/* const toggleAddOns = async (req, res) => {
 try {
    const {subscribedserviceId, stripe_subscription_item_id, user_cred,autoRenew } = req.body
    const subscriptionItem=await stripe.subscriptionItems.retrieve(stripe_subscription_item_id)
    console.log(subscriptionItem)
    await stripe.subscriptions.update(subscriptionItem.subscription, {
      cancel_at_period_end: !autoRenew, 
    })
    await db.promise().query(
    `UPDATE subscribedservices
    SET is_cancelled = ?
    WHERE id = ? AND stripe_subscription_item_id = ? AND user_id = (
     SELECT id FROM users WHERE cred = ?
    )`,
    [autoRenew?0:1,subscribedserviceId, stripe_subscription_item_id, user_cred]
    );

    res.json({ message: "Subscription changed successfully." });
  } catch (err) {
    console.error("❌ Cancel Subscription Error:", err);
    res.status(500).json({ error: err.message });
 }
} */
//upgrade
const upgradeAddOn = async (req, res) => {
    const { stripe_item_id, additionalQuantity } = req.body;
    const userId = req.user.id;
    console.log('upgradeAddOn called:', { stripe_item_id, additionalQuantity, userId });

    try {
        const [menu] = await menuDb.promise().query(
            'SELECT uuid FROM menu WHERE user_id=?', [userId]
        );
        if (!menu.length) return res.status(403).json({ message: 'Unauthorized.' });

        const [addon] = await menuDb.promise().query(
            'SELECT stripe_payment_intent FROM add_ons WHERE menu_id=? AND stripe_payment_intent=?',
            [menu[0].uuid, stripe_item_id]
        );
        if (!addon.length) return res.status(403).json({ message: 'Unauthorized.' });
        const updatedItem = await stripe.subscriptionItems.update(stripe_item_id, {
            quantity: additionalQuantity,
            proration_behavior: 'always_invoice',
        });

        // Step 5: Return updated quantity
        res.json({ quantity: additionalQuantity, updatedItem });

    } catch (err) {
        console.error(err);

        // Fallback: redirect to Billing Portal
        try {
            const subscriptionItem = await stripe.subscriptionItems.retrieve(stripe_item_id);
            const subscription = await stripe.subscriptions.retrieve(subscriptionItem.subscription);
            const session = await stripe.billingPortal.sessions.create({
                customer: subscription.customer,
                return_url: 'https://moonlinks.me/',
            });
            res.json({ url: session.url });
        } catch (error) {
            res.status(500).json({ error: error.message });
        }
    }
};



const getAnalytics = async (req, res) => {
    const userId = req.user.id;
    try {
        const [menu] = await menuDb.promise().query('SELECT uuid FROM menu WHERE user_id=?', [userId])
        if (menu == null || menu.length == 0) { return res.status(404).json({ message: 'No Menu Linked to User' }) }
        const menuUuid = menu[0].uuid
        const [analytics] = await menuDb.promise().query('SELECT event_date,clicks FROM analytics WHERE menu_uuid=? ORDER BY event_date ASC', [menuUuid])
        res.status(200).json({ message: 'successfully read', data: analytics })
    } catch (error) {
        return res.status(400).json({ message: 'error getting analytics' })
    }
}
const addAnalytics = async (req, res) => {
    const origin = req.headers.origin;

    if (!origin) {
        return res.status(400).json({ message: 'Missing Origin header' });
    }

    const hostname = new URL(origin).hostname;
    const subdomain = hostname.split('.')[0].toLowerCase();
    try {
        const [menu] = await menuDb.promise().query('SELECT uuid FROM menu WHERE name_lower=?', [subdomain])
        if (menu == null || menu.length == 0) { return res.status(404).json({ message: 'No Menu Linked to User' }) }
        const menuUuid = menu[0].uuid
        await menuDb.promise().query(`
  INSERT INTO analytics (menu_uuid, clicks)
  VALUES (?, 1)
  ON DUPLICATE KEY UPDATE clicks = clicks + 1
`, [menuUuid]);

        res.status(200).json({ message: 'successfully added' })
    } catch (error) {
        return res.status(400).json({ message: 'error adding to analytics' })
    }
}

const clientReview = async (req, res) => {
    try {
        const data = req.body
        const userIdQuery = await menuDb.promise().query('SELECT user_id FROM menu WHERE name_lower=?', [data.menuName])
        const [rows] = userIdQuery;
        if (rows.length == 0) return res.status(404).json({ message: 'domain name not found' })
        const userId = rows[0].user_id;

        const credQuery = await db.promise().query('SELECT cred FROM users WHERE id=?', [userId]) // ✅ use userId, not userIdQuery[0].user_id
        const [credRows] = credQuery;
        if (credRows.length == 0) return res.status(404).json({ message: 'user id not found' })
        const cred = credRows[0].cred;
        const filledStars = '★'.repeat(data.rating);
        const emptyStars = '☆'.repeat(5 - data.rating);

        await sendMail({
            to: cred,
            subject: 'MOON LINKS Menu Review',
            text: `A new client rated you ${data.rating} stars! Review by ${data.name}: ${data.desc}`,
            html: `<div style="font-family: Arial, sans-serif; background:#f6f6f6; padding:20px;">
        <div style="max-width:500px; margin:auto; background:white; padding:20px; border-radius:10px;">
            <img 
            src="https://moonlinks.me/imgs/logo.png"
            alt="MOON LINKS"
            style="width:140px; margin-bottom:20px;"
            />
            <h2 style="color:#111;">Menu Review</h2>

            <div style="text-align:center; margin-bottom:16px;">
                <span style="font-size:32px; letter-spacing:4px; color:#f5a623;">${filledStars}</span><span style="font-size:32px; letter-spacing:4px; color:#ccc;">${emptyStars}</span>
            </div>

            <div style="
                font-size:24px;
                font-weight:bold;
                letter-spacing:4px;
                background:#f0f0f0;
                padding:10px;
                text-align:center;
                border-radius:6px;
            ">
                By ${data.name},
            </div>
            <p>${data.desc}</p>
            <hr>
        </div>
    </div>`
        });
        res.status(200).json({ message: 'Feedback Successfully sent!' })
    } catch (error) {
        return res.status(400).json({ message: 'couldnt send review' })
    }
}
module.exports = {
    getMenuSnapshot, getMenuAssets, publishMenu, setName, uploadImage, getMenuForClient, getAddOns, getAnalytics, addAnalytics,
    createCheckoutforAddOns, upgradeAddOn, addDomain, checkDomain, removeDomain, getDomain, clientReview
}