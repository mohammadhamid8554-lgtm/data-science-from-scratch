/*
TITLE       Practical SQL for Real-World Data Science
DATABASE    shopdb
DATA SOURCE Olist Brazilian e-commerce dataset

PURPOSE
Build one repeatable SQL workflow: inspect raw data, validate quality, join sources,
segment records, analyze trends, and calculate descriptive features for reporting or
machine-learning pipelines.

WORKFLOW
01 Data access and filtering       02 Sorting and aggregation
03 Missing-value diagnostics       04 Relational joins
05 Segmentation                    06 Date-time features
07 Subqueries and CTEs             08 Window-based analytics

DATA SCIENCE ANALOGIES
- Filtering is cohort selection: isolate customers or transactions that meet a rule.
- Aggregation is summarization: convert transaction rows into KPIs.
- CTEs are analytical pipeline steps: keep intermediate data readable and reusable.
- Window functions are feature engineering: calculate rankings and trends without losing row grain.
- Date extraction creates time features: separate purchase date and purchase time for analysis.
- Joins combine facts with dimensions: enrich orders with customer, item, payment, or review data.

CONVENTION
Each topic starts with a short description, followed immediately by executable SQL.
The comments explain the business question and data science use, not SQL syntax only.
*/

-- Select the working database once, so table names remain readable throughout the script.
USE shopdb;


-- -----------------------------------------------------------------------------
-- 1. Selecting columns
-- -----------------------------------------------------------------------------

-- SELECT chooses which columns to return; this query retrieves only the order_id column.
-- FROM identifies olist_orders_dataset as the source table.
SELECT order_id
FROM olist_orders_dataset;

-- The * wildcard requests every column; LIMIT 1 restricts the result to one sample row.
SELECT *
FROM olist_orders_dataset
LIMIT 1;


-- -----------------------------------------------------------------------------
-- 2. Filtering records
-- -----------------------------------------------------------------------------

-- WHERE filters rows; this query keeps only delivered orders and LIMIT returns 10 examples.
SELECT
    order_id,
    order_status
FROM olist_orders_dataset
WHERE order_status = 'delivered'
LIMIT 10;

-- This uses WHERE to find canceled orders instead of delivered orders.
SELECT
    order_id,
    order_status
FROM olist_orders_dataset
WHERE order_status = 'canceled'
LIMIT 10;

-- AND combines two conditions, so both the status and customer_id must match.
SELECT
    order_id,
    order_status,
    customer_id
FROM olist_orders_dataset
WHERE order_status = 'canceled'
  AND customer_id = '3f8c8a3b0f6f0e0e8f7c7b8c5d4e3f2a'
LIMIT 10;

-- This query filters all orders belonging to one customer by matching customer_id exactly.
SELECT
    order_id,
    order_status
FROM olist_orders_dataset
WHERE customer_id = '9ef432eb6251297304e76186b10a928d';


-- -----------------------------------------------------------------------------
-- 3. Sorting records
-- -----------------------------------------------------------------------------

-- ORDER BY sorts rows; DESC places the newest purchase timestamps first.
SELECT
    order_id,
    order_purchase_timestamp
FROM olist_orders_dataset
ORDER BY order_purchase_timestamp DESC
LIMIT 10;

-- ASC sorts timestamps from earliest to latest, showing the 10 oldest purchase records.
SELECT
    order_id,
    order_purchase_timestamp
FROM olist_orders_dataset
ORDER BY order_purchase_timestamp ASC
LIMIT 10;

-- WHERE filters for delivered orders first, then ORDER BY and LIMIT select the five newest ones.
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

-- COUNT(*) counts every row in the table, including each order record.
SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;

-- GROUP BY creates one row for each order status, and COUNT(*) counts rows in each group.
SELECT
    order_status,
    COUNT(*) AS order_count
FROM olist_orders_dataset
GROUP BY order_status;

-- The grouped counts can be sorted with an alias or the calculated value using DESC.
SELECT
    order_status,
    COUNT(*) AS order_count
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY order_count DESC;

-- COUNT(*) in a scalar subquery returns the overall row count for each status percentage.
-- ROUND limits the calculated percentage to two decimal places.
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

-- HAVING filters grouped results after GROUP BY; it keeps statuses with more than 1,000 orders.
SELECT
    order_status,
    COUNT(order_id) AS order_count
FROM olist_orders_dataset
GROUP BY order_status
HAVING COUNT(order_id) > 1000
ORDER BY order_count DESC;


-- -----------------------------------------------------------------------------
-- 5. SQL clause execution order
-- -----------------------------------------------------------------------------

--
-- Conceptual execution order:
-- 1. FROM       - Select the source table.
-- 2. WHERE      - Filter individual rows.
-- 3. GROUP BY   - Organize rows into groups.
-- 4. HAVING     - Filter grouped results.
-- 5. SELECT     - Choose columns or calculated values.
-- 6. ORDER BY   - Sort the final result.
-- 7. LIMIT      - Restrict the number of returned rows.
--


-- -----------------------------------------------------------------------------
-- 6. Summarizing payment values
-- -----------------------------------------------------------------------------

-- SUM adds all payment values, while ROUND reduces the result to two decimal places.
SELECT
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM olist_order_payments_dataset;

-- COUNT(*) counts all rows, while COUNT(column) counts only non-NULL values in that column.
SELECT
    COUNT(*) AS total_rows,
    COUNT(payment_value) AS non_null_values
FROM olist_order_payments_dataset;

-- AVG calculates the arithmetic mean of payment_value and ignores NULL values.
SELECT
    ROUND(AVG(payment_value), 2) AS average_payment_value
FROM olist_order_payments_dataset;

-- Aggregate functions can be combined in one SELECT to summarize several payment statistics together.
SELECT
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value,
    COUNT(payment_value) AS payment_record_count
FROM olist_order_payments_dataset;


-- -----------------------------------------------------------------------------
-- 7. Finding payment boundaries
-- -----------------------------------------------------------------------------

-- MIN returns the lowest non-NULL payment value.
SELECT
    MIN(payment_value) AS minimum_payment
FROM olist_order_payments_dataset;

-- MAX returns the highest non-NULL payment value.
SELECT
    MAX(payment_value) AS maximum_payment
FROM olist_order_payments_dataset;

-- The WHERE clause restricts the count to payments whose value is exactly zero.
SELECT COUNT(*) AS zero_payment_records
FROM olist_order_payments_dataset
WHERE payment_value = 0;

-- COUNT(*) verifies how many records contain the previously identified maximum payment.
SELECT COUNT(*) AS maximum_payment_records
FROM olist_order_payments_dataset
WHERE payment_value = 7274.88;

-- This query combines row count, non-NULL count, minimum, and maximum in a single result.
SELECT
    COUNT(*) AS total_rows,
    COUNT(payment_value) AS non_null_values,
    MIN(payment_value) AS minimum_payment,
    MAX(payment_value) AS maximum_payment
FROM olist_order_payments_dataset;


-- -----------------------------------------------------------------------------
-- 8. Summarizing credit-card payments
-- -----------------------------------------------------------------------------

-- LIMIT 1 shows the structure and values of an example payment row.
SELECT *
FROM olist_order_payments_dataset
LIMIT 1;

-- WHERE filters to credit-card rows before the aggregate functions calculate their summaries.
SELECT
    COUNT(payment_type) AS credit_card_payment_records,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value,
    MIN(payment_value) AS lowest_payment_value,
    MAX(payment_value) AS highest_payment_value
FROM olist_order_payments_dataset
WHERE payment_type = 'credit_card';


-- -----------------------------------------------------------------------------
-- 9. Checking missing delivery dates
-- -----------------------------------------------------------------------------

-- DATABASE() returns the name of the currently selected database.
SELECT DATABASE();

-- COUNT(column) ignores NULLs, so subtracting it from COUNT(*) estimates missing delivery dates.
SELECT
    COUNT(*) AS total_rows,
    COUNT(order_delivered_customer_date) AS recorded_dates,
    COUNT(*) - COUNT(order_delivered_customer_date) AS missing_dates
FROM olist_orders_dataset;

-- SHOW COLUMNS describes the datatype and constraints of the selected delivery-date column.
SHOW COLUMNS
FROM olist_orders_dataset
LIKE 'order_delivered_customer_date';

-- IS NULL specifically identifies records whose delivery date is stored as SQL NULL.
SELECT COUNT(*) AS null_delivery_dates
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NULL;

-- Empty strings are different from NULLs, so they must be checked separately with = ''.
SELECT COUNT(*) AS empty_string_delivery_dates
FROM olist_orders_dataset
WHERE order_delivered_customer_date = '';

-- OR combines both missing-date representations, while GROUP BY summarizes them by order status.
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NULL
   OR order_delivered_customer_date = ''
GROUP BY order_status
ORDER BY total_orders DESC;

-- Parentheses group the two missing-date conditions while AND requires the status to be delivered.
SELECT
    order_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_customer_date
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND (
      order_delivered_customer_date IS NULL
      OR order_delivered_customer_date = ''
  );

-- This query inspects earlier delivery stages for delivered orders missing a customer delivery date.
SELECT
    order_id,
    order_approved_at,
    order_delivered_carrier_date
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND (
      order_delivered_customer_date IS NULL
      OR order_delivered_customer_date = ''
  );

-- Comparing estimate and carrier dates may help explain why a customer delivery date is missing.
SELECT
    order_id,
    order_estimated_delivery_date,
    order_delivered_carrier_date
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND (
      order_delivered_customer_date IS NULL
      OR order_delivered_customer_date = ''
  );


-- -----------------------------------------------------------------------------
-- 10. Reviewing selected orders
-- -----------------------------------------------------------------------------

-- IN checks whether each order_id matches any value in the supplied list.
SELECT
    order_id,
    review_score,
    review_comment_title,
    review_creation_date,
    review_answer_timestamp
FROM olist_order_reviews_dataset
WHERE order_id IN (
    '2d1e2d5bf4dc7227b3bfebb81328c15f',
    'f5dd62b788049ad9fc0526e3ad11a097',
    '2ebdfc4f15f23b91474edf87475f108e'
);

-- CASE identifies each missing-date type, allowing separate counts for NULL and empty-string values.
SELECT
    COUNT(*) AS total_missing_count,
    COUNT(CASE
        WHEN order_delivered_customer_date IS NULL THEN 1
    END) AS null_count,
    COUNT(CASE
        WHEN order_delivered_customer_date = '' THEN 1
    END) AS empty_string_count
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NULL
   OR order_delivered_customer_date = '';


-- -----------------------------------------------------------------------------
-- 11. Combining and validating related tables
-- -----------------------------------------------------------------------------

-- Keys identify records and define relationships between tables:
--   * A primary key (PK) uniquely identifies one row in a table.
--   * A foreign key (FK) references a primary key in another table.
--
-- Data grain describes what one row represents:
--   * olist_orders_dataset      -> One order
--   * olist_order_items_dataset -> One item within an order

-- LEFT JOIN preserves every order and adds matching item data when available.
SELECT
    o.order_id,
    oi.order_id AS item_order_id
FROM olist_orders_dataset AS o
LEFT JOIN olist_order_items_dataset AS oi
    ON o.order_id = oi.order_id;

-- IS NULL identifies orders that have no matching record in the items table.
-- This validates whether every order has at least one associated item.
SELECT
    o.order_id,
    oi.order_id AS item_order_id
FROM olist_orders_dataset AS o
LEFT JOIN olist_order_items_dataset AS oi
    ON o.order_id = oi.order_id
WHERE oi.order_id IS NULL;

-- IS NOT NULL keeps only order-item matches from the joined tables.
-- Because the items table can contain multiple rows per order, COUNT(*) counts
-- matched order-item rows rather than distinct orders.
SELECT COUNT(*) AS matched_order_item_rows
FROM olist_orders_dataset AS o
LEFT JOIN olist_order_items_dataset AS oi
    ON o.order_id = oi.order_id
WHERE oi.order_id IS NOT NULL;

-- Selecting the order and product identifiers confirms the join relationship.
SELECT
    o.order_id,
    oi.product_id
FROM olist_orders_dataset AS o
LEFT JOIN olist_order_items_dataset AS oi
    ON o.order_id = oi.order_id;


-- -----------------------------------------------------------------------------
-- 12. Categorizing order statuses
-- -----------------------------------------------------------------------------

-- CASE assigns each order status to a business-friendly category in the result set.
SELECT
    order_id,
    order_status,
    CASE
        WHEN order_status = 'delivered' THEN 'Completed'
        WHEN order_status = 'canceled' THEN 'Cancelled'
        ELSE 'In Progress'
    END AS order_category
FROM olist_orders_dataset;

-- The CASE expression is used in GROUP BY to count orders by category.
-- This produces one summary row for Completed, Cancelled, and In Progress orders.
SELECT
    CASE
        WHEN order_status = 'delivered' THEN 'Completed'
        WHEN order_status = 'canceled' THEN 'Cancelled'
        ELSE 'In Progress'
    END AS order_category,
    COUNT(*) AS order_count
FROM olist_orders_dataset
GROUP BY order_category;


-- -----------------------------------------------------------------------------
-- 13. Working with date and time values
-- -----------------------------------------------------------------------------

-- LIMIT 1 retrieves one row so the purchase-timestamp format can be inspected.
SELECT *
FROM olist_orders_dataset
LIMIT 1;

-- DATE and TIME extract the calendar date and clock time from a timestamp.
-- The earliest five purchase timestamps are shown for this example.
SELECT
    order_id,
    DATE(order_purchase_timestamp) AS purchase_date,
    TIME(order_purchase_timestamp) AS purchase_time
FROM olist_orders_dataset
ORDER BY order_purchase_timestamp ASC
LIMIT 5;

-- Sorting by date in ascending order and time in descending order displays
-- the earliest dates first, with the latest purchase time on each date first.
SELECT
    order_id,
    order_purchase_timestamp
FROM olist_orders_dataset
ORDER BY
    DATE(order_purchase_timestamp) ASC,
    TIME(order_purchase_timestamp) DESC
LIMIT 5;


-- Practice Exercise:
-- Retrieve the five most recent orders. If multiple orders have the same purchase
-- timestamp, sort them by order ID in ascending order for a consistent result.
SELECT
    order_id,
    order_purchase_timestamp
FROM olist_orders_dataset
ORDER BY
    order_purchase_timestamp DESC,
    order_id ASC
LIMIT 5;


-- Subqueries in SQL


-- Return payments whose value is greater than the average payment value.
-- This scalar subquery calculates the overall payment benchmark first.
SELECT
    payment_value
FROM olist_order_payments_dataset
WHERE payment_value > (
    SELECT AVG(payment_value)
    FROM olist_order_payments_dataset
);


-- Return the payment row(s) associated with the highest payment value.
-- This scalar subquery retrieves the maximum value in the payments dataset.
SELECT
    payment_value
FROM olist_order_payments_dataset
WHERE payment_value = (
    SELECT MAX(payment_value)
    FROM olist_order_payments_dataset
);


-- Count distinct orders placed by customers located in the SP state.
-- The subquery provides the list of customer IDs that satisfy the location filter.
SELECT
    COUNT(DISTINCT order_id) AS sp_state_order_count
FROM olist_orders_dataset
WHERE customer_id IN (
    SELECT customer_id
    FROM olist_customers_dataset
    WHERE customer_state = 'SP'
);


-- Return customers who have at least one order with delivered status.
-- The subquery creates a list of customer IDs to use for filtering.
-- Find customer IDs that appear in at least one delivered order.
-- The inner query returns a list of matching customer IDs for the IN filter.
SELECT
    customer_id
FROM olist_customers_dataset
WHERE customer_id IN (
    SELECT customer_id
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
);


-- Find canceled orders and return each matching customer's ID and state.
-- IN compares each outer customer ID against the list from the subquery.
SELECT
    customer_id,
    customer_state
FROM olist_customers_dataset
WHERE customer_id IN (
    SELECT customer_id
    FROM olist_orders_dataset
    WHERE order_status = 'canceled'
);


-- Count how many distinct customers have placed at least one canceled order.
-- DISTINCT prevents a customer from being counted again when they have several
-- canceled orders. The subquery supplies only the customer IDs that match.
SELECT
    COUNT(DISTINCT customer_id)
FROM olist_customers_dataset
WHERE customer_id IN (
    SELECT customer_id
    FROM olist_orders_dataset
    WHERE order_status = 'canceled'
);



-- Common table expressions (CTEs) name a query result so it can be reused
-- within the statement. This first example returns all delivered orders.
WITH delivered_orders AS (
    SELECT *
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
)
SELECT *
FROM delivered_orders;


-- Limit the CTE result to a small sample when exploring the data. A LIMIT
-- makes it easier to inspect rows without returning the full result set.
WITH delivered_orders AS (
    SELECT *
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
)
SELECT *
FROM delivered_orders
LIMIT 10;


-- Filter the delivered-order set to one customer to inspect their order
-- records. Replace the ID to investigate a different customer.
WITH delivered_orders AS (
    SELECT *
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
)
SELECT *
FROM delivered_orders
WHERE customer_id = '41ce2a54c0b03bf3443c3d931a367089';


-- Join delivered orders to customer attributes, then aggregate by state.
-- The descending sort highlights states with the most delivered orders.
WITH delivered_orders AS (
    SELECT *
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
)
SELECT
    c.customer_state,
    COUNT(*) AS delivered_order_count
FROM delivered_orders AS d
JOIN olist_customers_dataset AS c
    ON d.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY delivered_order_count DESC;


-- Check referential integrity: a NULL customer ID after a LEFT JOIN means
-- that the delivered order has no matching row in the customer table.
WITH delivered_orders AS (
    SELECT *
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
)
SELECT COUNT(*) AS unmatched_delivered_order_count
FROM delivered_orders AS d
LEFT JOIN olist_customers_dataset AS c
    ON d.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- Profile customer IDs in the customer table. Compare total, non-NULL, and
-- distinct counts to identify missing IDs or duplicate customer records.
SELECT
    COUNT(*) AS total_rows,
    COUNT(customer_id) AS non_null_ids,
    COUNT(DISTINCT customer_id) AS unique_ids
FROM olist_customers_dataset;


-- Return a few examples of delivered orders without a matching customer.
-- Reviewing IDs can help diagnose join-key or data-quality issues.
WITH delivered_orders AS (
    SELECT *
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
)
SELECT d.customer_id
FROM delivered_orders AS d
LEFT JOIN olist_customers_dataset AS c
    ON d.customer_id = c.customer_id
WHERE c.customer_id IS NULL
LIMIT 10;


-- Check whether a specific customer ID exists in the customer dimension.
SELECT customer_id
FROM olist_customers_dataset
WHERE customer_id = '9ef432eb6251297304e76186b10a928d';


-- Profile customer IDs in the orders table using the same metrics, making
-- it possible to compare key completeness and uniqueness across tables.
SELECT
    COUNT(*) AS total_rows,
    COUNT(customer_id) AS non_null_ids,
    COUNT(DISTINCT customer_id) AS unique_ids
FROM olist_orders_dataset;


-- Preview customer IDs from each table to confirm their values and format.
SELECT customer_id
FROM olist_customers_dataset
LIMIT 5;


-- Preview order-side customer IDs and compare them with the customer table.
SELECT customer_id
FROM olist_orders_dataset
LIMIT 5;


-- Use multiple CTEs to build a readable workflow: first select delivered
-- orders, then isolate one customer's orders, and finally return the result.
WITH delivered_orders AS (
    SELECT *
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
),
customer_orders AS (
    SELECT *
    FROM delivered_orders
    WHERE customer_id = '9ef432eb6251297304e76186b10a928d'
)
SELECT *
FROM customer_orders;



-- Find the five customers who have the most delivered orders.
-- The first CTE keeps only delivered orders, and the second CTE counts
-- how many delivered orders each unique customer has.
WITH delivered_orders AS(
    SELECT
        *
    FROM
        olist_orders_dataset
    WHERE
        order_status = 'delivered'
),
customer_order_count AS(
SELECT
    c.customer_unique_id,
    COUNT(*) AS order_count
FROM
    delivered_orders AS d
    INNER JOIN olist_customers_dataset AS c
    ON d.customer_id = c.customer_id
GROUP BY
    c.customer_unique_id
)
SELECT
    customer_unique_id,
    order_count
FROM
    customer_order_count
ORDER BY
    order_count DESC
LIMIT
    5;


-- 1. THE INTUITION
-- Suppose we want to count delivered orders per customer.

-- With GROUP BY:
--   - Combines rows belonging to the same customer.
--   - Produces one row per customer.

-- With a window function:
--   - Calculates a value across related rows.
--   - Keeps the original rows instead of collapsing them.


-- ============================================================
-- WINDOW FUNCTIONS: BASIC DEFINITION AND DATA SCIENCE USE CASE
-- ============================================================
-- A window function performs a calculation across a set of related rows
-- while preserving every row in the result. Unlike GROUP BY, it does not
-- reduce the output to one row per group.
--
-- The OVER clause defines the window:
--   - OVER() evaluates the full result set.
--   - PARTITION BY divides rows into groups for independent calculations.
--   - ORDER BY determines the sequence used for ranking or running totals.
--
-- In data science, window functions are useful for calculating running
-- metrics, comparing records over time, identifying rankings, and creating
-- features for analytical or machine-learning workflows without losing
-- the original row-level detail.


-- 1. Grand total
-- Purpose: Calculate the total payment value across the entire dataset.
-- The OVER() clause creates one window containing every row.
SELECT
    payment_type,
    payment_value,
    SUM(payment_value) OVER () AS total_payment_value
FROM
    olist_order_payments_dataset;


-- 2. Total by payment type
-- Purpose: Calculate a separate payment total for each payment type.
-- PARTITION BY creates an independent window for every payment type.
SELECT
    payment_type,
    payment_value,
    SUM(payment_value) OVER (
        PARTITION BY payment_type
    ) AS total_payment_value_by_type
FROM
    olist_order_payments_dataset;


-- 3. Running total by payment type
-- Purpose: Build a cumulative payment total for each payment type.
-- PARTITION BY separates the groups, while ORDER BY controls accumulation.
SELECT
    payment_type,
    payment_value,
    SUM(payment_value) OVER (
        PARTITION BY payment_type
        ORDER BY payment_value
    ) AS running_total
FROM
    olist_order_payments_dataset;


-- 4. Row position within each payment type
-- Purpose: Assign a unique sequence number after sorting payments by value.
-- ROW_NUMBER is useful for deduplicating records or selecting top rows per group.
SELECT
    payment_type,
    payment_value,
    ROW_NUMBER() OVER (
        PARTITION BY payment_type
        ORDER BY payment_value
    ) AS row_number
FROM
    olist_order_payments_dataset;


-- 5. Dense ranking by payment type
-- Purpose: Rank payment values within each payment type.
-- DENSE_RANK returns the next consecutive rank when values are tied.
SELECT
    payment_value,
    payment_type,
    DENSE_RANK() OVER (
        PARTITION BY payment_type
        ORDER BY payment_value
    ) AS payment_rank
FROM
    olist_order_payments_dataset;


-- 6. Previous payment value
-- Purpose: Compare each payment with the preceding payment in the same group.
-- LAG returns the value from the previous row based on the window's order.
SELECT
    payment_type,
    payment_value,
    LAG(payment_value) OVER (
        PARTITION BY payment_type
        ORDER BY payment_value ASC
    ) AS previous_payment
FROM
    olist_order_payments_dataset;


-- 7. Payment-to-payment difference
-- Purpose: Calculate the change from the previous payment value.
-- Filtering NULL values first produces a clean analytical intermediate table.
WITH ordered_payments AS (
    SELECT
        payment_type,
        payment_value,
        LAG(payment_value) OVER (
            PARTITION BY payment_type
            ORDER BY payment_value ASC
        ) AS previous_payment
    FROM
        olist_order_payments_dataset
    WHERE
        payment_type IS NOT NULL
        AND payment_value IS NOT NULL
)
SELECT
    payment_type,
    payment_value,
    previous_payment,
    payment_value - previous_payment AS payment_difference
FROM
    ordered_payments
ORDER BY
    payment_type,
    payment_value;


-- 8. Next payment value
-- Purpose: Compare each payment with the following payment in the same group.
-- LEAD retrieves a later row, which is useful for change and trend analysis.
SELECT
    payment_type,
    payment_value,
    LEAD(payment_value) OVER (
        PARTITION BY payment_type
        ORDER BY payment_value
    ) AS next_payment
FROM
    olist_order_payments_dataset;


-- 9. Next payment value with clean input
-- Purpose: Calculate the next payment after removing NULL payment dimensions.
-- Pre-filtering prevents incomplete records from affecting window calculations.
SELECT
    payment_type,
    payment_value,
    LEAD(payment_value) OVER (
        PARTITION BY payment_type
        ORDER BY payment_value ASC
    ) AS next_payment
FROM
    olist_order_payments_dataset
WHERE
    payment_type IS NOT NULL
    AND payment_value IS NOT NULL;


