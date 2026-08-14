const mysql = require('mysql2');
const catalogue_db = mysql.createPool({
  host: process.env.CATALOGUE_DB_HOST,
  user: process.env.CATALOGUE_DB_USER,
  password: process.env.CATALOGUE_DB_PASSWORD,
  database: process.env.CATALOGUE_DB_DATABASE
});
module.exports = catalogue_db