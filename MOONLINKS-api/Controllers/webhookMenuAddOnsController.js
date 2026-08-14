const db = require('../Utils/db');
const db2 = require('../Utils/menuDb');
const catalogueDb = require('../Utils/catalogueDB.js')
const stripe = require('../Utils/stripe');
const menuAddOnControllerWebhook = async (req, res) => {
  const sig = req.headers['stripe-signature'];
  let event;

  try {
    event = stripe.webhooks.constructEvent(
      req.body,
      sig,
      process.env.STRIPE_WEBHOOK_SECRET_MENU_ADD_ONS
    );
    console.log('💥 Stripe event received:', event.type);
  } catch (err) {
    console.error("❌ Invalid Webhook Signature:", err.message);
    return res.status(400).send(`Webhook Error: ${err.message}`);
  }
  // ── helper ──────────────────────────────────────────────────────────────

  const getProductDb = (type) => {
    if (type === 'menu_addon') return { productDb: db2, table: 'menu', fk: 'menu_id', addonsTable: 'add_ons' };
    if (type === 'catalogue_addon') return { productDb: catalogueDb, table: 'catalogues', fk: 'catalogue_uuid', addonsTable: 'catalogue_add_ons' };
    return null;
  };

  // ── checkout.session.completed ───────────────────────────────────────────

  if (event.type === 'checkout.session.completed') {
    const session = event.data.object;
    const type = session.metadata?.type;
    const config = getProductDb(type);
    if (session.mode !== 'subscription' || !config) return res.json({ ignored: true });

    const userId = session.metadata.userId;
    const addonQuantity = Number(session.metadata.addonQuantity);
    //const customerEmail = session.customer_email;

    const subscription = await stripe.subscriptions.retrieve(session.subscription);

    const subscriptionItem = subscription.items.data[0];

    const stripeSubscriptionItemId = subscriptionItem.id;
    const endsAt = new Date(subscriptionItem.current_period_end * 1000);

    const [rows] = await config.productDb.promise().query(
      `SELECT uuid FROM ${config.table} WHERE user_id=?`, [userId]
    );
    if (!rows.length) return res.status(404).json({ message: `No ${config.table} linked to this user` });
    const productUuid = rows[0].uuid;


    await config.productDb.promise().query(
      `INSERT INTO ${config.addonsTable} (${config.fk}, quantity, status, ends_at, stripe_payment_intent)
       VALUES (?, ?, 'active', ?, ?)
       ON DUPLICATE KEY UPDATE
         quantity = VALUES(quantity),
         status = VALUES(status),
         ends_at = VALUES(ends_at),
         stripe_payment_intent = VALUES(stripe_payment_intent)`,
      [productUuid, addonQuantity * 100, endsAt, stripeSubscriptionItemId]
    );

    res.json({ received: true });
  } else if (event.type === 'invoice.paid') {
    const info = event.data.object;
    console.log('All invoice lines price IDs:', 
    info.lines.data.map(l => ({ 
      priceId: l.price.id, 
      proration: l.proration,
      amount: l.amount 
    }))
  );
  console.log('MENU_ADDON_PRICE_ID env:', process.env.MENU_ADDON_PRICE_ID);
  console.log('CATALOGUE_ADDON_PRICE_ID env:', process.env.CATALOGUE_ADDON_PRICE_ID);
    const customerId = info.customer;
    const menuLine = info.lines.data.find(l =>
      l.price.id === process.env.MENU_ADDON_PRICE_ID);
    const catalogueLine = info.lines.data.find(l =>
      l.price.id === process.env.CATALOGUE_ADDON_PRICE_ID); 
    const line = menuLine || catalogueLine;
    const type = menuLine ? 'menu_addon' : catalogueLine ? 'catalogue_addon' : null;
    const config = getProductDb(type);
    console.log("line: ", config)
    if (!line || !config) return res.json({ ignored: true });
    try {
      const [user] = await db.promise().query(
        'SELECT id FROM users WHERE stripe_customer_id=?', [customerId]
      );
      if (!user.length) return res.json({ ignored: true });

      // ✅ Get ACTUAL quantity from the subscription item, not the invoice line
      const subscriptionId = info.subscription;
      const subscription = await stripe.subscriptions.retrieve(subscriptionId);
    const subscriptionItem = subscription.items.data.find(
      item => 
        item.price.id === process.env.MENU_ADDON_PRICE_ID || 
        item.price.id === process.env.CATALOGUE_ADDON_PRICE_ID
    );

      // ✅ Use the real current quantity from Stripe
      const actualQuantity = subscriptionItem ? subscriptionItem.quantity : line.quantity;
      console.log('actualQuantity from subscription:', actualQuantity);

      const [rows] = await config.productDb.promise().query(
        `SELECT uuid FROM ${config.table} WHERE user_id=?`, [user[0].id]
      );
      if (!rows.length) return res.json({ ignored: true });
      const productUuid = rows[0].uuid;

      const newEnd = new Date(line.period.end * 1000);
      await config.productDb.promise().query(
        `UPDATE ${config.addonsTable} SET quantity=?,status='active', ends_at=? WHERE ${config.fk}=?`,
        [actualQuantity * 100, newEnd, productUuid]
      );

      res.json({ received: true });
    } catch (error) {
      console.error('❌ invoice.paid error:', error);
      return res.status(500).json({ error: error.message });
    }
  } else if (event.type == 'invoice.payment_failed') {
    const info = event.data.object
    const customerId = info.customer;
    const menuLine = info.lines.data.find(l => l.price.id === process.env.MENU_ADDON_PRICE_ID);
    const catalogueLine = info.lines.data.find(l => l.price.id === process.env.CATALOGUE_ADDON_PRICE_ID);
    const type = menuLine ? 'menu_addon' : catalogueLine ? 'catalogue_addon' : null;
    const config = getProductDb(type);

    if (!config) return res.json({ ignored: true });
    try {
      const [user] = await db.promise().query('SELECT id FROM users WHERE stripe_customer_id=?', [customerId])
      if (!user.length) { return res.status(404).json({ message: 'user not found' }) }
      const [rows] = await config.productDb.promise().query(
        `SELECT uuid FROM ${config.table} WHERE user_id=?`, [user[0].id]
      );
      if (!rows.length) return res.status(404).json({ message: `no ${config.table} for this account` });
      const productUuid = rows[0].uuid;
      const [addonRows] = await config.productDb.promise().query(
        `SELECT ends_at, status FROM ${config.addonsTable} WHERE ${config.fk}=?`,
        [productUuid]
      );

      if (!addonRows.length) return res.json({ ignored: true });

      const currentEndsAt = new Date(addonRows[0].ends_at);
      const now = new Date();
      if (currentEndsAt > now) {
        console.log('⚠️ Payment failed but addon still active until:', currentEndsAt);
        return res.json({
          ignored: true,
          reason: 'addon_still_active',
          ends_at: currentEndsAt
        });
      }

      await config.productDb.promise().query(
        `UPDATE ${config.addonsTable} SET status='expired' WHERE ${config.fk}=?`,
        [productUuid]
      );
      res.json({ cancelled: true })
    } catch (error) {
      res.status(500).json({ message: error.message })
    }
  } else {
    res.json({ received: true });
  }
}

module.exports = { menuAddOnControllerWebhook };