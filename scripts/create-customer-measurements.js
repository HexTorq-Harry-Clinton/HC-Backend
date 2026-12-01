const fs = require('fs');
const path = require('path');
const { pool, poolConnect } = require('../config/db_harry_clinton');

(async () => {
  await poolConnect;
  const createSql = fs.readFileSync(path.join(__dirname, 'create-tbl-customer-measurements.sql'), 'utf8');
  const migrationSql = fs.readFileSync(path.join(__dirname, 'add-customer-garment-measurements.sql'), 'utf8');
  await pool.request().batch(createSql);
  await pool.request().batch(migrationSql);
  console.log('Customer measurements table is ready.');
  process.exit(0);
})().catch((error) => {
  console.error(error.message);
  process.exit(1);
});
