const db = require('../Utils/db');

const auth2 = async (req, res, next) => {
  const userId = req.user.id;
  const {subscribedServiceId}=req.query
  try {
       const [rows] = await db.promise().query(
      `
      SELECT id 
      FROM subscribedservices 
      WHERE user_id = ? 
        AND id = ? 
        AND is_active = 1
      `,
      [userId, subscribedServiceId]
    );

    if (rows.length === 0) {
      return res.status(403).json({ message: 'Access denied' });
    }

    next();
     
  } catch (error) {
    console.error(error);
    return res.status(400).json({ message: 'Invalid Workspace' });
  }
};

module.exports = {auth2};
