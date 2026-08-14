const stripe = require('../Utils/stripe');
const db = require('../Utils/db');
const db2 = require('../Utils/menuDb');
const catalogueDb = require('../Utils/catalogueDB');
const { userSockets, getIO } = require('../Utils/socket');
const stripeWebhook = async (req, res) => {
  let io;
  try {
    io = getIO();
  } catch (err) {
    console.error('❌ Socket.io not initialized yet');
  }
  const sig = req.headers['stripe-signature'];
  let event;

  try {
    event = stripe.webhooks.constructEvent(
      req.body,
      sig,
      process.env.STRIPE_WEBHOOK_SECRET
    );
    console.log('💥 Stripe event received:', event.type);
  } catch (err) {
    console.error("❌ Invalid Webhook Signature:", err.message);
    return res.status(400).send(`Webhook Error: ${err.message}`);
  }

  if (event.type === "checkout.session.completed") {
    const session = event.data.object;
    const connection = await db.promise().getConnection();

    try {
      await connection.beginTransaction();
      const customerId = session.customer;
      const customerEmail = session.customer_email;

      let user;

      const [customerRows] = await connection.query(
        "SELECT id, stripe_customer_id FROM users WHERE stripe_customer_id = ?",
        [customerId]
      );

      if (customerRows.length > 0) {
        user = customerRows[0];
      } else {
        // 2. FALLBACK TO EMAIL (FIRST PURCHASE CASE)
        const [emailRows] = await connection.query(
          "SELECT id, stripe_customer_id FROM users WHERE cred = ?",
          [customerEmail]
        );

        if (emailRows.length === 0) {
          await connection.rollback();
          return res.status(404).json({ message: "User not found." });
        }

        user = emailRows[0];
        if (!user.stripe_customer_id) {
          await connection.query(
            "UPDATE users SET stripe_customer_id = ? WHERE id = ?",
            [customerId, user.id]
          );

          user.stripe_customer_id = customerId;
        }
      }
      const subscription = await stripe.subscriptions.retrieve(
        session.subscription
      );

      const items = subscription.items.data;
      const now = new Date();

      const [subInsert] = await connection.query(
        "INSERT INTO subscriptions (admin_user_id, total_price, start_date) VALUES (?, ?, ?)",
        [user.id, session.amount_total / 100, now]
      );

      const subscriptionId = subInsert.insertId;

      // 5. LOOP & INSERT INTO SUBSCRIBEDSERVICES
      for (const item of items) {
        const priceId = item.price.id;
        const [planRows] = await connection.query(
          "SELECT id, name FROM service_plans WHERE stripe_price_id = ?",
          [priceId]
        );

        if (planRows.length === 0)
          throw new Error("Price ID not mapped in DB: " + priceId);

        const plan = planRows[0];
        console.log('test plan', JSON.stringify(plan, null, 2));
        const interval = item.price.recurring.interval;
        const intervalCount = item.price.recurring.interval_count;

        const startDate = new Date();
        const endDate = new Date();
        if (interval === "month") endDate.setMonth(endDate.getMonth() + intervalCount);
        if (interval === "year") endDate.setFullYear(endDate.getFullYear() + intervalCount);

        await connection.query(
          `INSERT INTO subscribedservices 
           (subscription_id,user_id, service_id, type, start_date, end_date, price, stripe_subscription_item_id)
           VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
          [
            subscriptionId,
            user.id,
            plan.id,
            'service',
            startDate,
            endDate,
            item.price.unit_amount / 100,
            item.id
          ]
        );
        if (plan.name.toLowerCase().includes("menu generator")) {
          const [menuRows] = await db2.promise().query(
            "SELECT uuid FROM menu WHERE user_id = ?",
            [user.id]
          );
          if (menuRows.length === 0) {
            const { v4: uuidv4 } = await import('uuid');
            const menuUuid = uuidv4();
            await db2.promise().query(
              "INSERT INTO menu (uuid, user_id, status) VALUES (?, ?, ?)",
              [menuUuid, user.id, 'draft']
            );
          }
        } else if (plan.name.toLowerCase().includes("catalogue")) {
          const [catRows] = await catalogueDb.promise().query(
            "SELECT uuid FROM catalogues WHERE user_id = ?", [user.id]
          );
          if (catRows.length === 0) {
            const { v4: uuidv4 } = await import('uuid');
            await catalogueDb.promise().query(
              "INSERT INTO catalogues (uuid, user_id) VALUES (?, ?)",
              [uuidv4(), user.id]
            );
          }
        }
      }
      const socketId = userSockets.get(String(user.id));
      console.log("socketId found:", socketId);

      if (socketId) {
        io.to(socketId).emit("subscription_updated", {
          cartAction: "clear"
        });
      }
      await connection.commit();
      res.json({ received: true });

    } catch (err) {
      console.error("❌ Webhook Processing Error:", err);
      await connection.rollback();
      res.status(500).json({ error: err.message });
    } finally {
      connection.release();
    }
  } else if (event.type === 'invoice.paid') {
    const invoice = event.data.object;
    if (invoice.billing_reason === 'subscription_create') {
      return res.json({ received: true });
    }
    const customerId = invoice.customer;
    const customerEmail = invoice.customer_email;
    const connection = await db.promise().getConnection();
    try {
      await connection.beginTransaction();

      let user = null;

      const [rowsByStripe] = await connection.query(
        "SELECT id FROM users WHERE stripe_customer_id = ?",
        [customerId]
      );

      if (rowsByStripe.length > 0) {
        user = rowsByStripe[0];
      } else {
        const [rowsByEmail] = await connection.query(
          "SELECT id FROM users WHERE cred = ?",
          [customerEmail]
        );

        if (rowsByEmail.length === 0) {
          await connection.rollback();
          return res.status(404).json({ message: "User not found." });
        }

        user = rowsByEmail[0];
      }

      const [subscribedServices] = await connection.query(
        'SELECT id, stripe_subscription_item_id FROM subscribedservices WHERE user_id = ? AND is_cancelled = 0',
        [user.id]
      );

      for (const line of invoice.lines.data) {
        const subscriptionItemId = line.subscription_item;

        const matchedService = subscribedServices.find(
          s => s.stripe_subscription_item_id === subscriptionItemId
        );

        if (!matchedService) {
          console.warn(`No service for subscription item ${subscriptionItemId}`);
          continue;
        }

        /* const interval = line.price.recurring.interval;
         const intervalCount = line.price.recurring.interval_count;
          let newEndDate = new Date();
   
         if (interval === 'year') {
           newEndDate.setFullYear(newEndDate.getFullYear() + intervalCount);
         } else if (interval === 'month') {
           newEndDate.setMonth(newEndDate.getMonth() + intervalCount);
         } else {
           throw new Error(`Unsupported interval: ${interval}`);
         } */
        let newEndDate = new Date(line.period.end * 1000);
        await connection.query(
          'UPDATE subscribedservices SET end_date = ?, price = price + ?, is_active = 1 WHERE id = ?',
          [newEndDate, line.amount / 100, matchedService.id]
        );
      }
      const socketId = userSockets.get(String(user.id));
      console.log("socketId found:", socketId);

      if (socketId) {
        io.to(socketId).emit("invoice_paid");
      }
      await connection.commit();
      res.json({ received: true });
    } catch (err) {
      await connection.rollback();
      console.error("invoice.paid error:", err);
      return res.status(500).json({ error: err.message });
    } finally {
      connection.release();
    }
  } else if (event.type == 'invoice.payment_failed') {

    const info = event.data.object
    const customerEmail = info.customer_email
    const customerId = info.customer
    const connection = await db.promise().getConnection()
    try {
      await connection.beginTransaction()
      let user = null;

      const [rowsByStripe] = await connection.query(
        "SELECT id FROM users WHERE stripe_customer_id = ?",
        [customerId]
      );

      if (rowsByStripe.length > 0) {
        user = rowsByStripe[0];
      } else {
        const [rowsByEmail] = await connection.query(
          "SELECT id FROM users WHERE cred = ?",
          [customerEmail]
        );

        if (rowsByEmail.length === 0) {
          await connection.rollback();
          return res.status(404).json({ message: "User not found." });
        }

        user = rowsByEmail[0];
      }
      const [subsctibedServices] = await connection.query('SELECT id,end_date,stripe_subscription_item_id FROM subscribedservices WHERE user_id=? AND is_cancelled=0', [user.id])
      if (subsctibedServices.length == 0) { return res.status(404).json({ message: 'this user has not subscribed to any service' }) }
      for (const item of info.lines.data) {
        const matchedService = subsctibedServices.find(s => s.stripe_subscription_item_id == item.subscription_item)
        if (!matchedService) continue;
        const periodEnd = new Date(item.period.end * 1000);
        const graceLimit = new Date(periodEnd);
        graceLimit.setDate(graceLimit.getDate() + 5);
        console.log(graceLimit)
        const endServiceDate = new Date(matchedService.end_date);

        if (endServiceDate <= graceLimit) {
          await connection.query(
            'UPDATE subscribedservices SET is_active=? WHERE id=?',
            [0, matchedService.id]
          );
        }
      }
      const socketId = userSockets.get(String(user.id));
      console.log("socketId found:", socketId);

      if (socketId) {
        io.to(socketId).emit("invoice_failed");
      }
      await connection.commit()
      res.json({ cancelled: true })
    } catch (error) {
      await connection.rollback()
      res.status(500).json({ message: error.message })
    } finally {
      connection.release()
    }
  } else {
    res.json({ received: true });
  }
};


module.exports = { stripeWebhook };
