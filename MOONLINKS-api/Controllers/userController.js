const db=require('../Utils/db')

const adminInv=async(req,res)=>{
    const {userCred,role}=req.body
    const {id}=req.user
    let results
    try {
        const searchQuery='SELECT id,is_admin,admin_id FROM users WHERE cred=?'
        [results]=await db.promise().query(searchQuery,[userCred])
        if(!results || results.length==0)return res.status(404).json({message:'user not found'})
        if(results[0].is_admin==1 || results[0].admin_id) return res.status(400).json({message:'cant add user'})  
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})
    }
    try {
        const insertQuery='INSERT INTO user_links (sender_id,reciever_id,role,type,status,expires_at) VALUES (?, ?, ?, "invite", "pending", NOW() + INTERVAL 7 DAY)'
        await db.promise().query(insertQuery,[id,results[0].id,role])
        const data={userCred,role}
        res.status(201).json({message:'sent invitation to user',data})
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})
    }
}
//here we should add data to get the user name
const getAdminInv=async(req,res)=>{
    const {id}=req.user
    let invites
    try {
        const getAdminInvQuery = `
            SELECT 
                ul.id AS linkId,
                ul.receiver_id AS userId,
                u.name AS userName,
                u.cred AS userCred,
                ul.role,
                ul.status,
                ul.expires_at
            FROM user_links ul
            JOIN users u ON ul.receiver_id = u.id
            WHERE ul.sender_id = ?
              AND ul.type = "invite"
              AND ul.expires_at > NOW()
        `;        
        [invites]=await db.promise().query(getAdminInvQuery,[id])
        if(!invites || invites.length==0)return res.status(400).json({message:'there is no sets for this admin'})
        res.status(200).json({message:'successfully retreived data',invites})
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})
    }
}

const cancelAdminInv=async(req,res)=>{
    const {id}=req.user
    const {invId}=req.body
    let searchInv
    try {
        const searchInvQuery='SELECT sender_id FROM user_links WHERE sender_id=? AND type="invite" AND expires_at > NOW()'
        [searchInv]=await db.promise().query(searchInvQuery,[id])
        if(!searchInv || searchInv.length==0)return res.status(400).json({message:'there is no sets for this admin'})
        if(searchInv[0].sender_id==id){
            try {
                const deleteQuery='DELETE FROM user_links WHERE id=?'
                await db.promise().query(deleteQuery,[invId])
                res.status(200).json({message:'canceled invitation'})
            } catch (error) {
                return res.status(400).json({message:'there was an issue fetching database'})
            }      
        }
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})      
    }
}

const getUserReq = async (req, res) => {
    const { id } = req.user;
    let results;

    try {
        const getQuery = `
            SELECT 
                ul.id AS linkId,
                ul.sender_id AS userId,
                u.name AS userName,
                u.cred AS userCred
            FROM user_links ul
            JOIN users u ON ul.sender_id = u.id
            WHERE ul.receiver_id = ?
              AND ul.type = "request"
              AND ul.status = "pending"
              AND ul.expires_at > NOW()
        `;

        [results] = await db.promise().query(getQuery, [id]);

        if (!results || results.length === 0) {
            return res.status(404).json({ message: 'No requests pending' });
        }

        res.status(200).json({ message: 'found users',results });
    } catch (error) {
        console.error(error);
        return res.status(400).json({ message: 'there was an issue fetching database' });
    }
};

const acceptUserReq=async(req,res)=>{
    const {id}=req.user
    const {userId,role}=req.body
    let roleId
    try {
        const acceptedQuery='UPDATE user_links SET status="accepted" role=? WHERE sender_id=? AND reciever_id=? AND expires_at > NOW()'
        await db.promise().query(acceptedQuery,[role,userId,id])
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})     
    }
    try {
        const addAdminQuery='UPDATE users SET admin_id=? WHERE id=?'
        await db.promise().query(addAdminQuery,[id,userId])
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})           
    }
    try {
        const searchRoleQuery='SELECT id FROM roles WHERE name=?'
        [roleId]=await db.promise().query(searchRoleQuery,[role])
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})           
    }
    try {
        const userRoleQuery='INSERT INTO userrole (user_id,role_id) VALUES(?,?)'
        await db.promise().query(userRoleQuery,[userId,roleId[0].id])
        res.status(200).json({ message: 'successfully added user' })
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})           
    }
}
const rejectUserReq=async(req,res)=>{
    const {id}=req.user
    const {userId}=req.body
    try {
        const acceptedQuery='UPDATE user_links SET status="rejected" WHERE sender_id=? AND reciever_id=? AND expires_at > NOW()'
        await db.promise().query(acceptedQuery,[userId,id])
        res.status(200).json({message:'user have been rejected'})
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})     
    }
}
//here i should create a new table to link each service whith its roles
const getAdminRoles=async(req,res)=>{

}
//USER PART
const userReq=async(req,res)=>{
    const {id}=req.user
    const {adminCred}=req.body
    let admins
    let result
    const searchAdminQuery='SELECT id,is_admin,admin_id FROM users WHERE cred=?'
    const searchReqQuery='SELECT receiver_id,expires_at FROM user_links WHERE sender_id=?'
    const addRequest='INSERT INTO user_links (sender_id,receiver_id,type,status,expires_at) VALUES(?,?,"request","pending",NOW() + INTERVAL 7 DAY)'
    try {
        [admins]=await db.promise().query(searchAdminQuery,[adminCred])
        if(!admins || admins.length==0) return res.status(400).json({message:'there is no admin with that credential'})
        if(!admins[0].is_admin || admins[0].admin_id) return res.status(400).json({message:'this admin is not available'})
    } catch (error) {
        return res.status(400).json({message:error+' err'})        
    }
    try {
        [result]=await db.promise().query(searchReqQuery,[id])
        if(result.length>0){
            if(result[0].receiver_id==admins[0].id && result[0].expires_at > new Date()){
                return res.status(400).json({message:'you cant send mqny requests to same admin'})
            }
        }
    } catch (error) {
        return res.status(400).json({message:error+' 2nd block'})        
    }
    try {
        await db.promise().query(addRequest,[id,admins[0].id])
        res.status(200).json({message:'request sent successfully'})
    } catch (error) {
        return res.status(400).json({message:error+' 3rd block'})                
    }
}

const getAdminReq=async(req,res)=>{
    const {id}=req.user
    try {
       const query = `
         SELECT ul.id AS link_id, ul.receiver_id,ul.status, u.name, u.cred
         FROM user_links ul
         JOIN users u ON ul.receiver_id = u.id
         WHERE ul.sender_id = ? 
           AND ul.expires_at > NOW() 
           AND ul.type = "request"
       `;

       const [results] = await db.promise().query(query, [id]);

       if (!results || results.length === 0) {
         return res.status(404).json({ message: "There are no requests made" });
       }

       res.status(200).json({
         message: "Found requests",
         data: results
       });
     } catch (error) {
       return res.status(400).json({ message: "There was an issue fetching database" });
     }
}   

const cancelUserReq=async(req,res)=>{
    const {reqId}=req.body
    const {id}=req.user
    try {
        const checkQuery='SELECT sender_id FROM user_links WHERE id=? AND expires_at > NOW()'
        const [check]=await db.promise().query(checkQuery,[reqId])
        if(!check || check[0].length==0)return res.status(404).json({ message: "This record is already canceled" });
        if(id != check[0].sender_id)return res.status(400).json({message:'this record is not available for your account'})
    } catch (error) {
        return res.status(400).json({ message: "There was an issue fetching database" });       
    }
    try {
        const delQuery='DELETE FROM user_links WHERE id=?'
        await db.promise().query(delQuery,[reqId])
        res.status(200).json({message:'query deleted'})
    } catch (error) {
        return res.status(400).json({ message: "There was an issue fetching database" });               
    }
}

const getUserInv=async(req,res)=>{
 const { id } = req.user;
    let results;

    try {
        const getQuery = `
            SELECT 
                ul.id AS linkId,
                ul.sender_id AS userId,
                u.name AS userName,
                u.cred AS userCred
            FROM user_links ul
            JOIN users u ON ul.sender_id = u.id
            WHERE ul.receiver_id = ?
              AND ul.type = "invite"
              AND ul.status = "pending"
              AND ul.expires_at > NOW()
        `;

        [results] = await db.promise().query(getQuery, [id]);

        if (!results || results.length === 0) {
            return res.status(404).json({ message: 'No requests pending' });
        }

        res.status(200).json({ message: 'found users',results });
    } catch (error) {
        console.error(error);
        return res.status(400).json({ message: 'there was an issue fetching database' });
    }
}

const acceptUserInv=async(req,res)=>{
    const {id}=req.user
    const {adminId,role}=req.body
    let roleId
    try {
        const acceptedQuery='UPDATE user_links SET status="accepted" role=? WHERE sender_id=? AND reciever_id=? AND expires_at > NOW()'
        await db.promise().query(acceptedQuery,[role,adminId,id])
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})     
    }
    try {
        const addAdminQuery='UPDATE users SET admin_id=? WHERE id=?'
        await db.promise().query(addAdminQuery,[adminId,id])
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})           
    }
    try {
        const searchRoleQuery='SELECT id FROM roles WHERE name=?'
        [roleId]=await db.promise().query(searchRoleQuery,[role])
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})           
    }
    try {
        const userRoleQuery='INSERT INTO userrole (user_id,role_id) VALUES(?,?)'
        await db.promise().query(userRoleQuery,[id,roleId[0].id])
        res.status(200).json({ message: 'successfully added user' })
    } catch (error) {
        return res.status(400).json({message:'there was an issue fetching database'})           
    }
}

const rejectUserInv=async(req,res)=>{
//same as rejectUserReq
}
/*get plan features:
start with getting all the subscribedservice_users where user_id=? AND status='active'
then list them into 2 categories admin or user of this service between admin and user
then get the subscribed services info from each of the subscribedservice_users tuples (logic between package and service)
get the service_id and get all of its features where if a feature is found we open 
*/
const loadSubscribedServices=async(req,res)=>{
    const userId=req.user.id
    try {
        /* const servicesData=await connection.query(`
           SELECT 
           ssu.main_role
           ss.id AS subscribedserviceId
           ss.end_date
           ss.is_active
           ss.is_cancelled
           sp.id AS serviceId
           sp.name
           sp.plan_type
           sp.price
           sp.duration_type
           s.id AS service_id
           s.code
           FROM ssu subscribedservice_users
           JOIN ss subscribedservices
            ON ssu.subscribedservice_id=ss.id
           JOIN sp service_plans
            ON ss.service_id=sp.id
           JOIN s services
            ON sp.service_id=s.id
           WHERE ssu.user_id=?
            `,[userId]) */
       const [rows] = await db.promise().query(`
  SELECT
    ss.id AS subscribedserviceId,
    ss.end_date,
    ss.is_active,
    ss.is_cancelled,
    ss.stripe_subscription_item_id,
    sp.id AS serviceId,
    sp.name,
    sp.plan_type,
    sp.price,
    sp.duration_type
  FROM subscribedservices AS ss
  JOIN service_plans AS sp
    ON ss.service_id = sp.id
  WHERE ss.user_id = ?
`, [userId]);

        if(rows.length==0)return res.status(404).json({message:'you still not subscribed to any service'})
         res.status(200).json({data:rows})   
       
    } catch (error) {
   
    console.error("SQL ERROR:", error);

    return res.status(400).json({
        message: 'error retrieving service data',
        error: error.message || String(error)
    });
}

}
module.exports={adminInv,cancelAdminInv,getAdminInv,getUserReq,acceptUserReq,rejectUserReq,userReq,getAdminReq,cancelUserReq,getUserInv,acceptUserInv,rejectUserInv,getAdminRoles,
               loadSubscribedServices}