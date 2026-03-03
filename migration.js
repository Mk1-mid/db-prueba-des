const fs = require('fs');
const mysql = require('mysql2/promise');
const mongoose = require('mongoose');
require('dotenv').config();

const CSV_PATH = process.argv[2] || process.env.CSV_PATH;

if (!CSV_PATH) {
  console.error('Falta la ruta del CSV. Uso: npm run migrate -- <ruta.csv>  (o define CSV_PATH en .env)');
  process.exit(1);
}
// conf mysql
const pool = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASS,
  database: process.env.DB_NAME,
});
// nosql schema
const auditLogSchema = new mongoose.Schema({
  action: { type: String, required: true },
  entity: { type: String, required: true },
  entity_id: { type: Number, required: true },
  timestamp: { type: Date, default: Date.now },
  details: { type: Object, required: true }
});
mongoose.model('AuditLog', auditLogSchema);

//funtions sql
async function getOrCreateSupplier(name, email) {
  const [rows] = await pool.query('SELECT id FROM suppliers WHERE name = ?', [name]);
  if (rows.length > 0) return rows[0].id;
  const [result] = await pool.query('INSERT INTO suppliers (name, email) VALUES (?, ?)', [name, email]);
  return result.insertId;
}

async function getOrCreateCustomer(name, email, address, phone) {
  const [rows] = await pool.query('SELECT id FROM customers WHERE email = ?', [email]);
  if (rows.length > 0) return rows[0].id;
  const [result] = await pool.query(
    'INSERT INTO customers (name, email, address, phone) VALUES (?, ?, ?, ?)',
    [name, email, address, String(phone)]
  );
  return result.insertId;
}

async function getOrCreateProduct(sku, name, category, price, supplierId) {
  const [rows] = await pool.query('SELECT id FROM products WHERE sku = ?', [sku]);
  if (rows.length > 0) return rows[0].id;
  const [result] = await pool.query(
    'INSERT INTO products (sku, name, category, price, supplier_id) VALUES (?, ?, ?, ?, ?)',
    [sku, name, category, price, supplierId]
  );
  return result.insertId;
}

async function createOrder(transactionId, date, customerId, productId, quantity, unitPrice) {
  const [rows] = await pool.query(
    'SELECT id FROM orders WHERE transaction_id = ? AND product_id = ?',
    [transactionId, productId]
  );
  if (rows.length > 0) return;
  const formattedDate = new Date(date).toISOString().split('T')[0];
  await pool.query(
    'INSERT INTO orders (transaction_id, date, customer_id, product_id, quantity, unit_price) VALUES (?, ?, ?, ?, ?, ?)',
    [transactionId, formattedDate, customerId, productId, quantity, unitPrice]
  );
}
// funtion csv
function parseCSV(text) {
  const rows = [];
  let row = [];
  let field = '';
  let inQuotes = false;

  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    const next = text[i + 1];

    if (inQuotes) {
      if (c === '"' && next === '"') { field += '"'; i++; continue; }
      if (c === '"') { inQuotes = false; continue; }
      field += c;
      continue;
    }

    if (c === '"') { inQuotes = true; continue; }
    if (c === ',') { row.push(field); field = ''; continue; }
    if (c === '\n') { row.push(field); rows.push(row); row = []; field = ''; continue; }
    if (c === '\r') continue;

    field += c;
  }
  if (field.length || row.length) { row.push(field); rows.push(row); }

  const cleaned = rows.filter(r => r.some(v => String(v).trim() !== ''));
  const headers = cleaned.shift();
  if (!headers) return [];

  return cleaned.map(r => Object.fromEntries(headers.map((h, idx) => [h, r[idx] ?? ''])));
}
// migration
async function migrate() {
  await mongoose.connect(process.env.MONGO_URI);

  const csvText = fs.readFileSync(CSV_PATH, 'utf8');
  const rows = parseCSV(csvText);

  for (const row of rows) {
    const supplierId = await getOrCreateSupplier(row.supplier_name, row.supplier_email);
    const customerId = await getOrCreateCustomer(
      row.customer_name, row.customer_email, row.customer_address, row.customer_phone
    );
    const productId = await getOrCreateProduct(
      row.product_sku, row.product_name, row.product_category, row.unit_price, supplierId
    );
    await createOrder(row.transaction_id, row.date, customerId, productId, row.quantity, row.unit_price);
  }

  await mongoose.disconnect();
  await pool.end();
}

migrate();