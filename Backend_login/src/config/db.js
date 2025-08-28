const mysql = require('mysql2/promise');
const dotenv = require('dotenv');
dotenv.config();

const pool = mysql.create.Pool({
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.BD_NAME,
    waitForConnections: true,
    connectionLimit:10,
    queueLimit:0
})

module.exports = pool;