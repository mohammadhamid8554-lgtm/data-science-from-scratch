/*
Title: Practical SQL Queries on the Olist Orders Dataset
Database: shopdb
Table: olist_orders_dataset

This script demonstrates basic filtering, sorting, counting, grouping,
and percentage calculations using SQL.
*/

USE shopdb;


-- -----------------------------------------------------------------------------
-- 1. Selecting columns
-- -----------------------------------------------------------------------------

-- Retrieve only order IDs from the orders table.
SELECT
    order_id
FROM olist_orders_dataset;


-- -----------------------------------------------------------------------------
-- 2. Filtering records
-- -----------------------------------------------------------------------------

-- Retrieve 10 delivered orders.
SELECT
    order_id,
    order_status
FROM olist_orders_dataset
WHERE order_status = 'delivered'
LIMIT 10;

-- Retrieve 10 canceled orders.
SELECT
    order_id,
    order_status
FROM olist_orders_dataset
WHERE order_status = 'canceled'
LIMIT 10;

-- Combine conditions with AND to find canceled orders for a specific customer.
SELECT
    order_id,
    order_status,
    customer_id
FROM olist_orders_dataset
WHERE order_status = 'canceled'
  AND customer_id = '3f8c8a3b0f6f0e0e8f7c7b8c5d4e3f2a'
LIMIT 10;

-- Retrieve all rows for a specific customer ID.
SELECT
    customer_id
FROM olist_orders_dataset
WHERE customer_id = '3f8c8a3b0f6f0e0e8f7c7b8c5d4e3f2a';

-- Retrieve one customer ID as a sample value.
SELECT
    customer_id
FROM olist_orders_dataset
LIMIT 1;

-- Retrieve the orders belonging to a specific customer.
SELECT
    order_id,
    order_status
FROM olist_orders_dataset
WHERE customer_id = '9ef432eb6251297304e76186b10a928d';


-- -----------------------------------------------------------------------------
-- 3. Sorting records
-- -----------------------------------------------------------------------------

-- List the 10 newest orders by purchase timestamp.
SELECT
    order_id,
    order_purchase_timestamp
FROM olist_orders_dataset
ORDER BY order_purchase_timestamp DESC
LIMIT 10;

-- List the 10 oldest orders by purchase timestamp.
SELECT
    order_id,
    order_purchase_timestamp
FROM olist_orders_dataset
ORDER BY order_purchase_timestamp ASC
LIMIT 10;

-- Find the five most recently purchased delivered orders.
SELECT
    order_id,
    order_purchase_timestamp
FROM olist_orders_dataset
WHERE order_status = 'delivered'
ORDER BY order_purchase_timestamp DESC
LIMIT 5;


-- -----------------------------------------------------------------------------
-- 4. Counting and grouping records
-- -----------------------------------------------------------------------------

-- Count the total number of records in the table.
SELECT
    COUNT(*) AS total_records
FROM olist_orders_dataset;

-- Count how many orders belong to each order status.
SELECT
    order_status,
    COUNT(*) AS order_count
FROM olist_orders_dataset
GROUP BY order_status;

-- Sort grouped results so that the most common statuses appear first.
SELECT
    order_status,
    COUNT(*) AS order_count
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY order_count DESC;

-- Calculate each status's share of all orders, rounded to two decimal places.
SELECT
    order_status,
    COUNT(*) AS order_count,
    (
        SELECT COUNT(*)
        FROM olist_orders_dataset
    ) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM olist_orders_dataset
        ),
        2
    ) AS status_percentage
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY order_count DESC;


-- -----------------------------------------------------------------------------
-- 5. Inspecting table structure and query execution order
-- -----------------------------------------------------------------------------

-- Return one complete record to inspect the available columns and sample values.
SELECT
    *
FROM olist_orders_dataset
LIMIT 1;

-- Equivalent practical example: find five recently delivered orders.
SELECT
    order_status,
    order_purchase_timestamp
FROM olist_orders_dataset
WHERE order_status = 'delivered'
ORDER BY order_purchase_timestamp DESC
LIMIT 5;

/*
SQL clauses execute conceptually in this order:
1. FROM       - Select the source table.
2. WHERE      - Filter rows based on the specified condition.
3. GROUP BY   - Organize filtered rows into groups, when used.
4. HAVING     - Filter grouped results, when used.
5. SELECT     - Choose the returned columns or calculated values.
6. ORDER BY   - Sort the final result.
7. LIMIT      - Restrict the number of returned rows.
*/



-- -----------------------------------------------------------------------------
-- 6. Summarizing payment values
-- -----------------------------------------------------------------------------

-- Calculate the total value of all recorded payments.
SELECT
    ROUND(SUM(payment_value), 2) AS total_payment
FROM olist_order_payments_dataset;

-- Compare the total number of rows with the number of non-null payment values.
SELECT
    COUNT(*) AS total_rows,
    COUNT(payment_value) AS non_null_values
FROM olist_order_payments_dataset;

-- Calculate the average payment value, rounded to two decimal places.
SELECT
    ROUND(AVG(payment_value), 2) AS average_payment_value
FROM olist_order_payments_dataset;

-- Summarize the total, average, and number of payment records in one result.
SELECT
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value,
    COUNT(payment_value) AS total_payment_records
FROM olist_order_payments_dataset;

-- -----------------------------------------------------------------------------
-- 7. Finding payment value boundaries
-- -----------------------------------------------------------------------------

-- Find the smallest recorded payment value.
SELECT
    MIN(payment_value) AS minimum_payment
FROM olist_order_payments_dataset;

-- Count records whose payment value is exactly zero.
SELECT
    COUNT(*) AS zero_payment_records
FROM olist_order_payments_dataset
WHERE payment_value = 0;

-- Show row count, non-null payment count, and minimum payment together.
SELECT
    COUNT(*) AS total_rows,
    COUNT(payment_value) AS non_null_values,
    MIN(payment_value) AS minimum_payment
FROM olist_order_payments_dataset;

-- Find the largest recorded payment value.
SELECT
    MAX(payment_value) AS maximum_payment
FROM olist_order_payments_dataset;

-- Count records that have the identified maximum payment value.
SELECT
    COUNT(*) AS maximum_payment_records
FROM olist_order_payments_dataset
WHERE payment_value = 7274.88;