const db=require('../Utils/db')
const stripe=require('../Utils/stripe')

const createCheckout=async(req,res)=>{  
    try {
    const {items}=req.body
    let id= req.user?.id
    const line_items=items.map((price)=>({price,quantity:1}))
    const query='SELECT cred, stripe_customer_id FROM users WHERE id=?'
    const [user]=await db.promise().query(query,[id])
    if(user.length===0){
      return res.json({message:'no user found'}) 
    }
    let stripe_cus=user[0]['stripe_customer_id']
    let customerEmail=user[0]['cred']
    const sessionConfig = {
      line_items,
      mode: 'subscription',
      allow_promotion_codes: true,
      success_url: "https://moonlinks.me/success",
      cancel_url: "https://moonlinks.me/cancel",
    };
    if (stripe_cus) {
      sessionConfig.customer = stripe_cus;
    } else {
      sessionConfig.customer_email = customerEmail;
    }
    const session = await stripe.checkout.sessions.create(sessionConfig);
    return res.json({url:session.url}) 
    } catch (error) {
      console.error('Stripe error:', error);
        return res.status(500).json({ error: "Stripe error" })
    }
}
const cancelSubscription = async (req, res) => {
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
}
const upgradePlan=async(req,res)=>{
  const {subscribedserviceId,servicePlanId,oldStripeSubscriptionItemId,newStripePriceId,priceToPay}=req.body
  try {   
  const updatedItem = await stripe.subscriptionItems.update(
      oldStripeSubscriptionItemId,
      {
        price: newStripePriceId,
        proration_behavior: 'always_invoice',
      }
    );
    console.log(priceToPay);
    await db.promise().query('UPDATE subscribedservices SET service_id=?, price=price+? WHERE id=?',[servicePlanId,parseFloat(priceToPay),subscribedserviceId])
    return res.status(200).json({
      success: true,
      subscriptionItem: updatedItem.id,
    });
  } catch (err) {
try {
    const subscriptionItem = await stripe.subscriptionItems.retrieve(oldStripeSubscriptionItemId);
    const subscription = await stripe.subscriptions.retrieve(subscriptionItem.subscription);
    const session = await stripe.billingPortal.sessions.create({
      customer: subscription.customer,
      return_url: 'https://moonlinks.me/',
    });
    return res.json({ url: session.url });
  } catch (fallbackErr) {
    return res.status(500).json({ error: fallbackErr.message });
  }
  }
}
const showUpgradablePlans=async(req,res)=>{
  try {
    const {serviceId}=req.query
    const [parentRows] = await db.promise().query(
  'SELECT service_id, price, duration_type FROM service_plans WHERE id=?',
  [serviceId]
);

if (!parentRows || parentRows.length === 0) {
  return res.status(404).json({ message: 'no parent ID with this value' });
}

const parentServiceId = parentRows[0].service_id;
const minimumPrice = parentRows[0].price;
const durationType = parentRows[0].duration_type;

const [upgradablePlans] = await db.promise().query(
  'SELECT * FROM service_plans WHERE service_id=? AND duration_type=? AND price>?',
  [parentServiceId, durationType, minimumPrice]
);

if (!upgradablePlans || upgradablePlans.length === 0) {
  return res.status(404).json({ message: 'no plans to upgrade' });
}

res.status(200).json({ upgradablePlans });

  } catch (error) {
    console.error("❌ Upgrade Subscription Error:", error);
    res.status(500).json({ error: error.message });
  }
}

const rechargeService = async (req, res) => {
  const { subscribedServiceId } = req.body;
  let id = req.user?.id;
  const connection = await db.promise().getConnection();

  try {
    await connection.beginTransaction();

    const [rows] = await connection.query(
      `SELECT * FROM subscribedservices WHERE id = ? AND user_id=?`,
      [subscribedServiceId, id]
    );

    if (!rows.length) {
      await connection.rollback();
      return res.status(404).json({ message: "Service not found" });
    }

    const service = rows[0];
    const [stripe_customer_id] = await connection.query('SELECT stripe_customer_id FROM users WHERE id=?', [service.user_id]);
    const [[service_price]] = await connection.query('SELECT price FROM service_plans WHERE id=?', [service.service_id]);
    const stripeCustomerId = stripe_customer_id[0].stripe_customer_id;
    const stripeSubscriptionItemId = service.stripe_subscription_item_id;
    const subItem = await stripe.subscriptionItems.retrieve(stripeSubscriptionItemId);
    const stripeSubscriptionId = subItem.subscription;

    await stripe.invoiceItems.create({
      customer: stripeCustomerId,
      subscription: stripeSubscriptionId,
      amount: Math.round(service_price.price * 100),
      currency: "usd",
      description: "Manual service recharge"
    }, {
      idempotencyKey: `recharge-${subscribedServiceId}-${Date.now()}`
    });

    const invoice = await stripe.invoices.create({
      customer: stripeCustomerId,
      subscription: stripeSubscriptionId,
      auto_advance: true
    });

    await stripe.invoices.finalizeInvoice(invoice.id);
    await stripe.invoices.pay(invoice.id);
    const newEndDate = new Date(subItem.current_period_end * 1000);
    await connection.query(
      'UPDATE subscribedservices SET end_date=?, is_active=1, price=price+? WHERE id=?',
      [newEndDate, service_price.price, subscribedServiceId]
    );
    await connection.commit();

    return res.json({
      success: true,
      invoiceId: invoice.id,
      message: "Service recharged successfully."
    });

  } catch (err) {
    await connection.rollback();
    console.error(`⚠️ Recharge failed for subscribedServiceId ${subscribedServiceId}:`, err.message);
    return res.status(500).json({ error: err.message });
  } finally {
    connection.release();
  }
};
const deleteAccount = async (req, res) => {
  let id = req.user?.id;
  const connection = await db.promise().getConnection();

  try {
    await connection.beginTransaction();

    // 1. Get all active subscriptions for this user
    const [services] = await connection.query(
      'SELECT stripe_subscription_item_id FROM subscribedservices WHERE user_id=? AND is_cancelled=0',
      [id]
    );

    // 2. Cancel each in Stripe (deduplicated) then mark cancelled in DB
    const subscriptionIds = new Set();

    for (const service of services) {
      const subItem = await stripe.subscriptionItems.retrieve(
        service.stripe_subscription_item_id
      );

      if (!subscriptionIds.has(subItem.subscription)) {
        await stripe.subscriptions.cancel(subItem.subscription);
        subscriptionIds.add(subItem.subscription);
      }

      await connection.query(
        'UPDATE subscribedservices SET is_cancelled=1, is_active=0 WHERE stripe_subscription_item_id=? AND user_id=?',
        [service.stripe_subscription_item_id, id]
      );
    }

    // 3. Deactivate the user
    await connection.query(
      'UPDATE users SET verified=0 WHERE id=?',
      [id]
    );

    await connection.commit();
    return res.json({ success: true, message: 'Account deleted successfully.' });

  } catch (err) {
    await connection.rollback();
    console.error('❌ Delete account error:', err.message);
    return res.status(500).json({ error: err.message });
  } finally {
    connection.release();
  }
};
const managePaymentMethods= async(req,res)=>{
  try {
    const id=req.user?.id
    const [rows]=await db.promise().query('SELECT stripe_customer_id FROM users WHERE id=?',[id])
    if(!rows.length || !rows[0].stripe_customer_id){
      return res.status(404).json({message:'No Stripe customer found.'})
    }
    const session=await stripe.billingPortal.sessions.create({
      customer:rows[0].stripe_customer_id,
      return_url:'https://moonlinks.me',
    })
    return res.json({url:session.url})
  } catch (error) {
    return res.status(500).json({error:error.message})
  }
}

module.exports={createCheckout,cancelSubscription,upgradePlan,showUpgradablePlans,rechargeService,deleteAccount,managePaymentMethods}