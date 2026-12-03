DROP DATABASE IF EXISTS shopdb;

CREATE DATABASE shopdb
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

USE shopdb;

SET SESSION cte_max_recursion_depth = 10000;

-- 1. Create tables
CREATE TABLE customers (
customer_id INT UNSIGNED PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
city VARCHAR(60),
segment ENUM('Consumer', 'Corporate', 'Small Business') NOT NULL,
signup_date DATE NOT NULL
);

CREATE TABLE products (
product_id INT UNSIGNED PRIMARY KEY,
product_name VARCHAR(120) NOT NULL,
category VARCHAR(50) NOT NULL,
unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE orders (
order_id INT UNSIGNED PRIMARY KEY,
customer_id INT UNSIGNED NOT NULL,
order_date DATE NOT NULL,
status ENUM('Delivered', 'Shipped', 'Cancelled', 'Returned') NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
INDEX idx_orders_cust_date (customer_id, order_date)
);

CREATE TABLE order_items (
order_id INT UNSIGNED NOT NULL,
product_id INT UNSIGNED NOT NULL,
quantity SMALLINT UNSIGNED NOT NULL,
discount DECIMAL(4, 3) NOT NULL DEFAULT 0,
PRIMARY KEY (order_id, product_id),
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2. Insert 500 customers
INSERT INTO customers
WITH RECURSIVE seq AS (
SELECT 1 AS n
UNION ALL
SELECT n + 1 FROM seq WHERE n < 500
)
SELECT
n,
CONCAT('Customer ', n),
CASE
WHEN MOD(n, 33) = 0 THEN NULL
ELSE ELT(MOD(n - 1, 5) + 1,
'Mumbai', 'Delhi', 'Bengaluru', 'Pune', 'Kolkata')
END,
ELT(MOD(n - 1, 3) + 1,
'Consumer', 'Corporate', 'Small Business'),
DATE_ADD('2024-01-01', INTERVAL MOD(n * 17, 540) DAY)
FROM seq;

-- 3. Insert 40 products
INSERT INTO products
WITH RECURSIVE seq AS (
SELECT 1 AS n
UNION ALL
SELECT n + 1 FROM seq WHERE n < 40
)
SELECT
n,
CONCAT('Product ', n),
ELT(MOD(n - 1, 4) + 1,
'Electronics', 'Furniture', 'Office Supplies', 'Apparel'),
ROUND(100 + MOD(n * 137, 4900) + n / 100, 2)
FROM seq;

-- 4. Insert 3,000 orders
INSERT INTO orders
WITH RECURSIVE seq AS (
SELECT 1 AS n
UNION ALL
SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
s.n,
MOD(s.n - 1, 500) + 1,
LEAST(
DATE_ADD(c.signup_date, INTERVAL MOD(s.n * 7, 300) DAY),
'2025-12-31'
),
CASE
WHEN MOD(s.n, 10) < 7 THEN 'Delivered'
WHEN MOD(s.n, 10) = 7 THEN 'Shipped'
WHEN MOD(s.n, 10) = 8 THEN 'Cancelled'
ELSE 'Returned'
END
FROM seq AS s
JOIN customers AS c
ON c.customer_id = MOD(s.n - 1, 500) + 1;

-- 5. Insert 1–3 distinct product lines per order
INSERT INTO order_items (order_id, product_id, quantity, discount)
SELECT
o.order_id,
MOD(o.order_id * 3 + line_no.k * 7, 40) + 1,
MOD(o.order_id + line_no.k, 5) + 1,
CASE MOD(o.order_id + line_no.k, 4)
WHEN 0 THEN 0.050
WHEN 1 THEN 0.100
ELSE 0.000
END
FROM orders AS o
JOIN (
SELECT 1 AS k
UNION ALL SELECT 2
UNION ALL SELECT 3
) AS line_no
ON line_no.k <= 1 + MOD(o.order_id, 3);

-- 6. Verify row counts
SELECT
(SELECT COUNT(*) FROM customers) AS customers,
(SELECT COUNT(*) FROM products) AS products,
(SELECT COUNT(*) FROM orders) AS orders,
(SELECT COUNT(*) FROM order_items) AS order_items;

SELECT
    COUNT(*) AS order_count,
    COUNT(DISTINCT customer_id) AS customers_with_orders
FROM orders;


SHOW TABLES;


-- Where Clause (Filtering like Pandas)

DESCRIBE customers;

