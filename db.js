const mysql = require("mysql2/promise");

const pool = mysql.createPool({
  host: process.env.DB_HOST || "192.168.1.6",
  user: process.env.DB_USER || "chengfeng",
  password: process.env.DB_PASSWORD || "t8dstx4XhXnWpMEh",
  database: process.env.DB_NAME || "chengfeng",
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
});

async function query(sql, params = []) {
  const [rows] = await pool.query(sql, params);
  return rows;
}

module.exports = {
  pool,
  query,
};
