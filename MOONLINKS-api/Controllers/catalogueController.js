const catalogueDb = require('../Utils/catalogueDB')
const db = require('../Utils/db')
const stripe = require('../Utils/stripe')

const getCatalogueSnapshot = async (req, res) => {
    const userId = req.user.id;
    const { subscribedServiceId } = req.query;
    const catalogueQuery = 'SELECT uuid, name FROM catalogues WHERE user_id=?';
    const snapshotQuery =
        'SELECT * FROM catalogue_snapshots WHERE catalogue_uuid=? ORDER BY version DESC LIMIT 1';

    try {
        const [catalogues] = await catalogueDb.promise().query(catalogueQuery, [userId]);
        const [features] = await db.promise().query(
            `SELECT feature_key, feature_value FROM servicefeatures WHERE service_id=(SELECT service_id FROM subscribedservices WHERE id=?)`,
            [subscribedServiceId])

        // User has no catalogue yet → valid state
        if (catalogues.length === 0) {
            return res.status(200).json({
                snapshot: null,
                isNew: true,
                reason: 'no_catalogue',
                features: features,
                name: ''
            });
        }

        const catalogueUuid = catalogues[0].uuid;
        const name = catalogues[0].name;

        const [snapshots] = await catalogueDb.promise().query(snapshotQuery, [catalogueUuid]);

        // User has catalogue but no snapshot yet → valid state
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
            message: 'Failed to retrieve catalogue snapshot',
        });
    }
};

const setName = async (req, res) => {
    const userId = req.user.id
    const { name } = req.body
    if (!name || name.trim() === '') {
        return res.status(400).json({ message: 'Name cannot be empty' })
    }
    const setNameQuery = 'UPDATE catalogues SET name=? WHERE user_id=?'
    const searchNameQuery = 'SELECT name_lower FROM catalogues WHERE name_lower=?'
    try {
        const [searchedName] = await catalogueDb.promise().query(searchNameQuery, [name.toLowerCase()])
        if (searchedName.length > 0) return res.status(400).json({ message: 'Name Not Available' })
        await catalogueDb.promise().query(setNameQuery, [name, userId])
        res.status(200).json({ message: 'Name Changed Successfuly!' })
    } catch (error) {
        if (error.code === 'ER_DUP_ENTRY') {
            return res.status(400).json({ message: 'Name Not Available' })
        }
        return res.status(400).json({ message: 'error searching for names' })
    }
}


const getCatalogueAssets = async (req, res) => {
    const query = 'SELECT * FROM assets'
    try {
        const [assets] = await catalogueDb.promise().query(query)
        if (assets.length === 0) return res.status(404).json({ message: 'no assets found' })
        res.status(200).json({ assets })
    } catch (error) {
        return res.status(400).json({ message: 'couldnt get catalogue assets' })
    }
}

const publishCatalogue = async (req, res) => {
    const userId = req.user.id
    const payload = req.body.payload;
    const { subscribedServiceId } = req.query
    if (!payload) return res.status(400).json({ message: 'payload missing' })
    const catalogueQuery = 'SELECT uuid FROM catalogues WHERE user_id=?'
    const searchQuery = 'SELECT MAX(version) as lastVersion FROM catalogue_snapshots WHERE catalogue_uuid=?'
    const publishSnapshotQuery = 'INSERT INTO catalogue_snapshots (uuid, catalogue_uuid, version, payload) VALUES (?, ?, ?, ?)'
    const cleanupQuery = `
                        DELETE ms FROM catalogue_snapshots ms
                        JOIN (SELECT catalogue_uuid, MAX(version) as maxVersion FROM catalogue_snapshots WHERE catalogue_uuid=? ) t
                        ON ms.catalogue_uuid = t.catalogue_uuid
                        WHERE ms.version < t.maxVersion - 1`
    const connection = await catalogueDb.promise().getConnection()
    try {
        await connection.beginTransaction()
        const [subCheck] = await db.promise().query(
  'SELECT id FROM subscribedservices WHERE id=? AND user_id=?',
  [subscribedServiceId, userId]
)
if (!subCheck.length) return res.status(403).json({ message: 'Unauthorized' })
        const [results] = await connection.query(catalogueQuery, [userId])
        if (results.length == 0) return res.status(404).json({ message: 'user doesnt have catalogue subscription' })
        const catalogueId = results[0].uuid
        const [snapshots] = await connection.query(searchQuery, [catalogueId])
        let lastVersion = snapshots[0].lastVersion ? snapshots[0].lastVersion : 0
        const newVersion = lastVersion + 1
        const { v4: uuidv4 } = await import('uuid');
        const snapUuid = uuidv4()
        const customSnapUuid = `snap-${snapUuid}`
        await connection.query(publishSnapshotQuery, [customSnapUuid, catalogueId, newVersion, JSON.stringify(payload)])
        await connection.query(cleanupQuery, [catalogueId])
        await connection.commit()
        res.status(200).json({
            message: 'catalogue successfully published',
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


/* const getFeatures = async (subServiceId, payload) => {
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
*/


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
            'catalogue_generator',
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
        const url = `/catalogue_generator/clients/${userId.toString()}/${fileName}`;

        return res.json({ url });
    } catch (err) {
        console.error('Upload Error:', err);
        return res.status(500).json({ error: 'Could not upload image' });
    }
};

const getCatalogueForClient = async (req, res) => {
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
        if (host.endsWith('catalogue.moonlinks.me')) {
            const parts = host.split('.');
            const subdomain = parts.length > 3 ? parts[0] : null;
            if (!subdomain) {
                return res.status(400).json({ message: 'Invalid subdomain' });
                //add a custom catalogue payload
            }
            const [catalogueRows] = await catalogueDb.promise().query(
                'SELECT uuid FROM catalogues WHERE name_lower = ?',
                [subdomain]
            );

            if (!catalogueRows.length) {
                return res.status(404).json({ message: 'catalogue not found' });
            }
            uuid = catalogueRows[0].uuid
        }
        else {
            const [domainName] = await catalogueDb.promise().query('SELECT catalogue_uuid FROM catalogue_domains WHERE domain = ? LIMIT 1', [host])
            if (!domainName.length) {
                return res.status(404).json({ message: 'Domain not added' })
            }
            uuid = domainName[0].catalogue_uuid
        }

        const [snapshotRows] = await catalogueDb.promise().query(
            'SELECT payload FROM catalogue_snapshots WHERE catalogue_uuid = ? ORDER BY version DESC LIMIT 1',
            [uuid]
        );

        if (!snapshotRows.length) {
            return res.status(404).json({ message: 'No snapshot available for this catalogue' });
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

        // 1. Get catalogue
        const [catalogue] = await catalogueDb.promise().query(
            'SELECT uuid FROM catalogues WHERE user_id=?',
            [userId]
        );

        if (!catalogue.length) {
            return res.status(404).json({ message: 'No catalogue Linked to User' });
        }

        const catalogueUuid = catalogue[0].uuid;
        console.log("✅ catalogue UUID:", catalogueUuid);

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
                    content: "catalogue.moonlinks.me",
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
                    content: "catalogue.moonlinks.me",//"www." + domain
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
        console.log(`${domain} + ${catalogueUuid} + ${zoneId} + ${nameservers}`)
        // 4. DB insert
        await catalogueDb.promise().query(
            `INSERT INTO catalogue_domains 
            (domain, catalogue_uuid, status, cloudflare_zone_id, ns1, ns2) 
            VALUES (?, ?, ?, ?, ?, ?)`,
            [domain, catalogueUuid, 'pending', zoneId, nameservers[0], nameservers[1]]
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
        const [catalogue] = await catalogueDb.promise().query('SELECT uuid FROM catalogues WHERE user_id=?', [userId])
        if (!catalogue.length) { return res.status(200).json({ message: 'No catalogue Linked to User' }) }
        const catalogueUuid = catalogue[0].uuid
        const [domains] = await catalogueDb.promise().query('SELECT status FROM catalogue_domains WHERE domain=? AND catalogue_uuid= ?', [domain, catalogueUuid])
        if (!domains.length) {
            return res.status(200).json({ message: "no domain linked to this user" })
        }
        let cname
        try {
            cname = await dns.resolveCname(domain)
        } catch (error) {
            return res.status(200).json({ message: "No CNAME record found" })
        }
        const isValid = cname.includes("catalogue.moonlinks.me");
        if (!isValid) {
            return res.status(200).json({
                message: 'Domain not pointing to our server yet!',
                status: 'pending'
            });
        }
        await catalogueDb.promise().query(
            'UPDATE catalogue_domains SET status="active" WHERE domain=? AND catalogue_uuid= ?',
            [domain, catalogueUuid]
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
        const [catalogue] = await catalogueDb.promise().query('SELECT uuid FROM catalogues WHERE user_id=?', [userId])
        if (!catalogue.length) { return res.status(404).json({ message: 'No catalogue Linked to User' }) }
        const catalogueUuid = catalogue[0].uuid
        const [rows] = await catalogueDb.promise().query(
            "SELECT cloudflare_zone_id FROM catalogue_domains WHERE catalogue_uuid=? AND domain=?",
            [catalogueUuid, domain]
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
        await catalogueDb.promise().query('DELETE FROM catalogue_domains WHERE catalogue_uuid=? AND domain= ?', [catalogueUuid, domain])
        res.status(200).json({ message: 'domain deleted successfully', deleted: true })
    } catch (error) {
        return res.status(400).json({ message: "Couldnt remove this domain" })
    }
}
const getDomain = async (req, res) => {
    const userId = req.user.id;
    try {
        const [catalogue] = await catalogueDb.promise().query('SELECT uuid FROM catalogues WHERE user_id=?', [userId])
        if (!catalogue.length) { return res.status(404).json({ message: 'No catalogue Linked to User' }) }
        const catalogueUuid = catalogue[0].uuid
        const [info] = await catalogueDb.promise().query('SELECT * FROM catalogue_domains WHERE catalogue_uuid=?', [catalogueUuid])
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
        const [catalogue] = await catalogueDb.promise().query('SELECT uuid FROM catalogues WHERE user_id=?', [userId])
        if (catalogue == null || catalogue.length == 0) { return res.status(404).json({ message: 'No catalogue Linked to User' }) }
        const catalogueUuid = catalogue[0].uuid
        const [addOns] = await catalogueDb.promise().query('SELECT ends_at,quantity,status,stripe_payment_intent FROM catalogue_add_ons WHERE catalogue_uuid=?', [catalogueUuid])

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
                price: process.env.CATALOGUE_ADDON_PRICE_ID,
                quantity: Number(quantity)
            }],
            success_url: "https://moonlinks.me/success",
            cancel_url: "https://moonlinks.me/cancel",
            metadata: {
                type: 'catalogue_addon',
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


const upgradeAddOn = async (req, res) => {
    const { stripe_item_id, additionalQuantity } = req.body;
    const userId = req.user.id;
    console.log('upgradeAddOn called:', { stripe_item_id, additionalQuantity, userId });

    try {
        const [catalogue] = await catalogueDb.promise().query(
            'SELECT uuid FROM catalogues WHERE user_id=?', [userId]
        );
        if (!catalogue.length) return res.status(403).json({ message: 'Unauthorized.' });

        const [addon] = await catalogueDb.promise().query(
            'SELECT stripe_payment_intent FROM catalogue_add_ons WHERE catalogue_uuid=? AND stripe_payment_intent=?',
            [catalogue[0].uuid, stripe_item_id]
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
        const [catalogue] = await catalogueDb.promise().query('SELECT uuid FROM catalogues WHERE user_id=?', [userId])
        if (catalogue == null || catalogue.length == 0) { return res.status(404).json({ message: 'No catalogue Linked to User' }) }
        const catalogueUuid = catalogue[0].uuid
        const [analytics] = await catalogueDb.promise().query('SELECT event_date,clicks FROM catalogue_analytics WHERE catalogue_uuid=? ORDER BY event_date ASC', [catalogueUuid])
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
        const [catalogue] = await catalogueDb.promise().query('SELECT uuid FROM catalogues WHERE name_lower=?', [subdomain])
        if (catalogue == null || catalogue.length == 0) { return res.status(404).json({ message: 'No catalogue Linked to User' }) }
        const catalogueUuid = catalogue[0].uuid
        await catalogueDb.promise().query(`
  INSERT INTO catalogue_analytics (catalogue_uuid, clicks)
  VALUES (?, 1)
  ON DUPLICATE KEY UPDATE clicks = clicks + 1
`, [catalogueUuid]);
        res.status(200).json({ message: 'successfully added' })
    } catch (error) {
        return res.status(400).json({ message: 'error adding to analytics' })
    }
}

module.exports = {
    getCatalogueSnapshot, getCatalogueAssets, publishCatalogue, setName, uploadImage, getCatalogueForClient, getAddOns, getAnalytics, addAnalytics,
    createCheckoutforAddOns, upgradeAddOn, addDomain, checkDomain, removeDomain, getDomain
}