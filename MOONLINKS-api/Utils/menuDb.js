const mysql = require('mysql2');
const menu_db = mysql.createPool({
  host: process.env.MENU_DB_HOST,
  user: process.env.MENU_DB_USER,
  password: process.env.MENU_DB_PASSWORD,
  database: process.env.MENU_DB_DATABASE
});
module.exports = menu_db