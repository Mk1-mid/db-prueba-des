# MegaStore 

REST API, data migration from Excel to MySQL and MongoDB.

## Setup
### 1. Install Dependencies
```bash
npm install
```

**Includes:**
- `express` - Web server
- `mysql2` - MySQL connection
- `mongoose` - MongoDB connection
- `dotenv` - Environment variables

### 2. Create .env File
```
PORT=3307
DB_HOST=168.119.182.3
DB_USER=root
DB_PASS=g0tIFJEQsKHm5$34Pxu1
DB_NAME=Db_MegaStore Global_miguelcalle

MONGO_URI=mongodb+srv://callerestrepomigueldavid_db_user:qluGtLiM8SU6BkTM@dbmegastoreglobalmiguel.m6bisot.mongodb.net/?appName=DbMegaStoreGlobalmiguelcalle

```

### 3. Create Database
```bash
mysql -u root -h 168.119.182.3 --port=3307 script.sql -p 
```

### 4. Import Data
```bash
node migrate
```

### 5. Start Server
```bash
node start
```
---
## Justification

### SQL 
 Data is separated into Suppliers, Customers, Products, and Orders tables. This prevents data duplication and keeps the database organized. Each table has a Primary Key (PK) and Foreign Keys (FK) to maintain referential integrity.

### NoSQL Implementation
MongoDB used for **Audit Logs**. When a user deletes a product from the SQL database, the system saves a complete record in MongoDB.

---

## Architecture

### MySQL - Main Data 

Tables: `suppliers`, `customers`, `products`, `orders`

**Why SQL?**
- Data has relationships (customers → orders → products)
- No duplicates (same email = same customer)
- Enforces rules (UNIQUE, NOT NULL, Foreign Keys)
- Safe transactions (rollback if error)
- Each fact stored once
- No redundant data


### MongoDB - Audit Logs

Collection: `deleteaudits`
- Fast writes for audit logs
- Flexible schema
- Self-contained data
---

## Endpoints

### Products
```
GET    /api/products          - List all
GET    /api/products/:id      - Get one
POST   /api/products          - Create
PUT    /api/products/:id      - Update
```

### Reports (BI)
```
GET /api/reports/sales-performance         - Sales by category
GET /api/reports/customer-analytics        - Customer RFM analysis
GET /api/reports/product-supplier-analysis - Product & supplier metrics
```

### Delete + Audit
```
DELETE /api/delete/suppliers/:id   - Delete & log to MongoDB
DELETE /api/delete/products/:id    - Delete & log to MongoDB
DELETE /api/delete/customers/:id   - Delete & log to MongoDB
GET    /api/delete/audit-trail     - View all deletions
```

---

## Files

```
src/
├── app.js              - Main server
├── db/
│   ├── mongo.js        - MongoDB connection
│   └── mysql.js        - MySQL connection
├── models/
│   └── DeleteAudit.js  - Audit schema
└── routes/
    ├── products.js     - CRUD endpoints
    ├── reports.js      - Report queries
    └── delete.js       - Delete + audit

docs/
├── script.sql          - Database creation
├── original_data.csv   - Sample data
└── ER_DIAGRAM.md       - Database design

migrate.js             - Excel → Database import
convertExcelToCSV.js   - Excel → CSV conversion
```

---

## Requirements

- Node.js 14+
- MySQL 8.0+
- MongoDB 4.4+

---

## Features

✓ Import Excel without duplicates (idempotent)
✓ CRUD for products
✓ 3 BI reports (sales, customers, products)
✓ Delete with automatic MongoDB audit trail
✓ Normalized SQL database (3NF)
✓ Simple, minimal code

---

**Status:** Ready  
**Version:** 1.0