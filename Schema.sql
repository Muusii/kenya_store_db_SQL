create database kenya_store_db;
create schema kenya_online_store;

-- ============================================================
-- Kenya Online Store — SQL Basics Project (PostgreSQL)
-- schema.sql : create the tables, then import the CSV data
-- ============================================================
create database kenya_store_db;
create schema kenya_online_store;
-- Run these in order inside your database (e.g. kenya_store_db).

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id  INTEGER PRIMARY KEY,
    full_name    VARCHAR(100),
    gender       VARCHAR(10),
    county       VARCHAR(50),
    signup_date  DATE
);

CREATE TABLE orders (
    order_id        INTEGER PRIMARY KEY,
    customer_id     INTEGER REFERENCES customers(customer_id),
    order_date      DATE,
    product         VARCHAR(100),
    category        VARCHAR(50),
    amount          NUMERIC(12,2),
    payment_method  VARCHAR(30),
    status          VARCHAR(20)
);

-- ------------------------------------------------------------
-- Import the data.
--
-- Option A — psql \copy (run from the sql_basics_project folder):
--   \copy customers FROM 'data/customers.csv' WITH (FORMAT csv, HEADER true);
--   \copy orders    FROM 'data/orders.csv'    WITH (FORMAT csv, HEADER true);
--
-- Option B — DBeaver / pgAdmin:
--   Right-click each table -> "Import Data" -> choose the matching CSV
--   -> tick "Header" -> finish.
-- ------------------------------------------------------------

-- Quick check after import:
-- SELECT COUNT(*) FROM customers;  -- expect 120
SELECT 
	count(*)
FROM customers;

-- SELECT COUNT(*) FROM orders;     -- expect 500
SELECT 
	count(*)
FROM orders;