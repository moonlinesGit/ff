const db=require('../Utils/db')

/********************************************************************************************************** */
/*************************************************GETTERS************************************************** */
/********************************************************************************************************** */
const getAllServices = async (req, res) => {
   /*  const query = `
        SELECT 
            sc.id AS category_id,
            sc.name AS category_name,

            s.id AS service_id,
            s.code AS service_code,
            s.name AS service_name,
            s.accepts_employees,
            s.stripe_product_id,

            sp.id AS plan_id,
            sp.name AS plan_name,
            sp.plan_type,
            sp.price,
            sp.duration_type,
            sp.is_active,
            sp.stripe_price_id

        FROM servicecategories sc
        JOIN servicecategorymapping scm ON scm.category_id = sc.id
        JOIN services s ON s.id = scm.service_id
        JOIN service_plans sp ON sp.service_id = s.id

        ORDER BY sc.id, s.id;
    `; */
  const query=`SELECT 
  s.id AS service_id,
  s.code AS service_code,
  s.name AS service_name,
  s.accepts_employees,
  s.stripe_product_id,

  sp.id AS plan_id,
  sp.name AS plan_name,
  sp.plan_type,
  sp.price,
  sp.duration_type,
  sp.is_active,
  sp.stripe_price_id

  FROM services s
  JOIN service_plans sp ON s.id=sp.service_id
  `;
    try {
        const [rows] = await db.promise().query(query);

        if (!rows || rows.length === 0) {
            return res.status(404).json({ message: 'no services found' });
        }
       /*   const categoriesMap = {};

        for (const row of rows) {

        } */
        res.status(200).json({ message: 'services found', services: rows });

    } catch (error) {
        console.error(error);
        return res.status(400).json({ message: 'There is an issue getting services' });
    }
}

const getHomeNews=async(req,res)=>{
    const getNewsQuery='SELECT * FROM news'
    try {
        [results]=await db.promise().query(getNewsQuery)
        if(results.length==0) return res.status(400).json({message:'there is no news'})
        res.status(200).json({results})
    } catch (error) {
        return res.status(400).json({message:'error getting news'})
    }
}
/********************************************************************************************************** */
/********************************************************************************************************** */
/********************************************************************************************************** */
module.exports={getAllServices,getHomeNews}