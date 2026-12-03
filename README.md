# 🐘 SQL Basics Practice Project — Kenya Online Store (PostgreSQL)

A beginner-friendly project to practise the **basics of SQL** in **PostgreSQL**:
`SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `DISTINCT`, aggregate functions
(`COUNT`, `SUM`, `AVG`), `GROUP BY`, `HAVING`, and a simple `JOIN`.

---

## 📦 The Dataset — two related tables

A small online store in Kenya. Customers place orders; every order belongs to
one customer (linked by `customer_id`).

**`customers`** — 120 rows · [`data/customers.csv`](./data/customers.csv)

| Column | Description |
|---|---|
| `customer_id` | Unique ID (primary key) |
| `full_name` | Customer name |
| `gender` | Male / Female |
| `county` | Kenyan county |
| `signup_date` | Date the customer registered |

**`orders`** — 500 rows · [`data/orders.csv`](./data/orders.csv)

| Column | Description |
|---|---|
| `order_id` | Unique ID (primary key) |
| `customer_id` | Which customer placed it (**foreign key** → customers) |
| `order_date` | Date of the order |
| `product` | Item ordered |
| `category` | Product category |
| `amount` | Order value in **KES** |
| `payment_method` | M-Pesa, Cash, Card, Airtel Money |
| `status` | Completed, Pending, Cancelled |

---

## 🚀 Setup

1. Create a database (in DBeaver / pgAdmin / psql):
   ```sql
   CREATE DATABASE kenya_store_db;
   ```
2. Connect to it and run **[`schema.sql`](./schema.sql)** to create the tables.
3. Import the two CSV files (import commands are inside `schema.sql`).
4. Confirm the load:
   ```sql
   SELECT COUNT(*) FROM customers;  -- 120
   SELECT COUNT(*) FROM orders;     -- 500
   ```

---

## 🎯 What You Will Practise

| Skill | Questions |
|---|---|
| `SELECT`, `WHERE`, `ORDER BY`, `LIMIT` | 1–5 |
| `DISTINCT`, aggregates (`COUNT`, `SUM`, `AVG`) | 6–9 |
| `GROUP BY` and `HAVING` | 10–13 |
| Simple `JOIN` between two tables | 14–15 |

---

## 📝 The 15 Practice Questions

**Basic SELECT / filtering**
1. Select the `full_name` and `county` of all customers.
2. List all customers from **Nairobi**.
3. Show all orders with an `amount` greater than **5000**, highest first.
4. Show the **5 largest** orders (order_id, product, amount).
5. List all orders with status **`Completed`** that were paid by **M-Pesa**.

**DISTINCT & aggregates**
6. How many **distinct counties** do the customers come from?
7. How many orders are in the `orders` table in total?
8. What is the **total revenue** (sum of `amount`) across all orders?
9. What is the **average order amount**? Round it to 2 decimal places.

**GROUP BY / HAVING**
10. Count the number of orders for **each payment method**.
11. Count the number of customers in **each county**, most first.
12. What is the **total amount** of orders for **each status**?
13. Which counties have **more than 10 customers**? (use `HAVING`)

**JOIN (two tables)**
14. Show each order's `order_id`, `product`, `amount`, and the customer's
    `full_name` and `county`. (join `orders` to `customers`)
15. What is the **total amount spent by each customer**? Show the customer's
    name and their total, highest spender first.

---

## 📌 Deliverables

1. A file `my_answers.sql` with one query per question, each labelled with a
   comment (e.g. `-- Q3`).
2. Push your project to GitHub — see **[GITHUB_GUIDE.md](./GITHUB_GUIDE.md)**.
