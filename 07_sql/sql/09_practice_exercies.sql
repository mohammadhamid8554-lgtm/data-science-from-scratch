-- -----------------------------------------------------------------------------
-- Practice questions: two questions for each topic
-- -----------------------------------------------------------------------------

-- 1. Selecting columns
-- Q1: From olist_customers_dataset, return customer_id, customer_city, and customer_state.
-- Q2: From olist_order_items_dataset, return order_id, product_id, and price for one sample row.

-- Q1: Select customer identifiers and location details.
-- 1. Selecting columns
-- Q1: Retrieve customer identifiers and location details for every customer.
SELECT
    customer_id,
    customer_city,
    customer_state
FROM
    olist_customers_dataset;

-- Q2: Select order, product, and price details from a sample item row.
SELECT
    order_id,
    product_id,
    price
FROM
    olist_order_items_dataset;



-- 2. Filtering records
-- Q1: Find every order whose fulfillment status is marked as "shipped".
SELECT
    *
FROM
    olist_orders_dataset
WHERE
    order_status = 'shipped';

-- Q2: Find Boleto payment records with a payment value greater than 100.
SELECT
    *
FROM
    olist_order_payments_dataset
WHERE
    payment_type = 'boleto'
    AND payment_value > 100;


-- 3. Sorting records
-- Q1: Return the 10 most recently approved orders from olist_orders_dataset.
-- Q2: Return the five highest-priced items from olist_order_items_dataset, sorting equal prices by order_id.

SELECT
    * 
FROM
    olist_orders_dataset
WHERE
    order_approved_at IS NOT NULL
ORDER BY
    order_approved_at DESC,
    order_id
LIMIT
    10;

SELECT
    *
FROM
    olist_order_items_dataset
ORDER BY
    price DESC,
    order_id ASC
LIMIT
    5;

-- 4. Counting and grouping records
-- Q1: Count orders by order_status and sort from the most common status to the least common.
-- Q2: Count order-item rows by product_id and show only products appearing in more than 100 item rows.


SELECT
    order_status,
    COUNT(*) AS order_count
FROM
    olist_orders_dataset
GROUP BY
    order_status
ORDER BY
    order_count DESC;

SELECT
    product_id,
    COUNT(*) AS order_item_count
FROM
    olist_order_items_dataset
GROUP BY
    product_id
HAVING
    COUNT(*) > 100;


-- 5. SQL clause execution order
-- Q1: Count orders placed in 2017 by status, keeping only statuses with more than 500 orders.
-- Q2: Find the three customer states with the most customers, considering only customers in cities beginning with 'S'.

SELECT
    order_status,
    COUNT(*) AS order_count
FROM
    olist_orders_dataset
WHERE
    YEAR(order_purchase_timestamp) = 2017
GROUP BY
    order_status
HAVING
    COUNT(*) > 500
ORDER BY
    order_count DESC;


SELECT
    customer_state,
    COUNT(*) AS customer_count
FROM
    olist_customers_dataset
WHERE
    customer_state LIKE 'S%'
GROUP BY
    customer_state
ORDER BY
    customer_count DESC,
    customer_state ASC
LIMIT
    3;

-- 6. Summarizing payment values
-- Q1: For each order_id in olist_order_payments_dataset, calculate the total payment_value.
-- Q2: Calculate the average payment_value by payment_type, rounded to two decimal places.

SELECT
    order_id,
    SUM(payment_value) AS total_payment_value
FROM
    olist_order_payments_dataset
GROUP BY
    order_id
ORDER BY
    total_payment_value DESC;

SELECT
    payment_type,
    ROUND(AVG(payment_value), 2) AS avg_payment_value
FROM
    olist_order_payments_dataset
GROUP BY
    payment_type
ORDER BY
    avg_payment_value DESC
    ;

-- 7. Finding payment boundaries
-- Q1: Find the minimum and maximum payment_value for each payment_type.
-- Q2: Count payment records with payment_value greater than 1,000.


SELECT
    payment_type,
    MIN(payment_value) AS minimum_payment_value,
    MAX(payment_value) AS maximum_payment_value
FROM
    olist_order_payments_dataset
GROUP BY
    payment_type;

SELECT
    COUNT(*) AS payment_greater_1000
FROM
    olist_order_payments_dataset
WHERE
    payment_value > 1000;

-- 8. Summarizing credit-card payments
-- Q1: For credit-card payments, calculate the total payment_value for each payment_installments value.
-- Q2: Find the average number of installments and the maximum payment_value among credit-card records.


SELECT
    payment_installments,
    payment_type,
   ROUND(SUM(payment_value), 2) AS total_payment_value
FROM
    olist_order_payments_dataset
WHERE
    payment_type = 'credit_card'
GROUP BY
    payment_installments
ORDER BY
    total_payment_value DESC;

SELECT
    payment_type,
    ROUND(AVG(payment_value), 2) AS average_payment_installment,
    MAX(payment_value) AS maximum_payment_value
FROM
    olist_order_payments_dataset
WHERE
    payment_type = 'credit_card';


-- 9. Checking missing delivery dates
-- Q1: Count orders by order_status where order_estimated_delivery_date is NULL.
-- Q2: Find delivered orders with a recorded carrier delivery date but no customer delivery date.

SELECT
    order_status,
    COUNT(*) AS order_count
FROM
    olist_orders_dataset
WHERE
    order_estimated_delivery_date IS NULL
GROUP BY
    order_status;


SELECT
    order_id,
    order_delivered_carrier_date
FROM
    olist_orders_dataset
WHERE
    order_status = 'delivered'
    AND order_delivered_carrier_date IS NOT NULL
    AND order_delivered_customer_date IS NULL;


-- 10. Reviewing selected orders
-- Q1: In olist_order_reviews_dataset, count reviews by review_score.
-- Q2: Find review rows where review_comment_title is NULL, returning order_id and review_score.

SELECT
    review_score,
    COUNT(*) AS review_count
FROM
    olist_order_reviews_dataset
GROUP BY
    review_score
ORDER BY
    review_count DESC;


SELECT
    order_id,
    review_score
FROM
    olist_order_reviews_dataset
WHERE
    review_comment_title IS NULL;


-- 11. Combining and validating related tables
-- Q1: Join orders to customers and count orders by customer_state.
-- Q2: Find order-item rows whose order_id has no matching row in olist_orders_dataset.


SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS order_count
FROM
    olist_orders_dataset AS o
JOIN
    olist_customers_dataset AS c
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_state
ORDER BY
    order_count DESC;

SELECT
    i.*
FROM
    olist_order_items_dataset AS i
LEFT JOIN
    olist_orders_dataset AS o
    ON i.order_id = o.order_id
WHERE
    o.order_id IS NULL;



-- 12. Categorizing order statuses
-- Q1: Categorize orders as 'Completed' when delivered, 'Cancelled' when canceled, or 'Other' otherwise; count each category.
-- Q2: Categorize payment rows as 'Multi-installment' when payment_installments > 1 and 'Single-installment' otherwise; count each category.


SELECT
    CASE
        WHEN order_status = 'delivered' THEN 'Completed'
        WHEN order_status = 'canceled' THEN 'Cancelled'
        ELSE 'Other'
    END AS order_category,
    COUNT(*) AS order_count
FROM
    olist_orders_dataset
GROUP BY
    CASE
        WHEN order_status = 'delivered' THEN 'Completed'
        WHEN order_status = 'canceled' THEN 'Cancelled'
        ELSE 'Other'
    END
ORDER BY
    order_category;


-- 13. Working with date and time values
-- Q1: Count orders by purchase year and month using order_purchase_timestamp.
-- Q2: Find the five earliest order_purchase_timestamp values, sorting ties by order_id.


-- Q1
SELECT
    EXTRACT(YEAR FROM order_purchase_timestamp) AS purchase_year,
    EXTRACT(MONTH FROM order_purchase_timestamp) AS purchase_month,
    COUNT(*) AS order_count
FROM
    olist_orders_dataset
GROUP BY
    EXTRACT(YEAR FROM order_purchase_timestamp),
    EXTRACT(MONTH FROM order_purchase_timestamp)
ORDER BY
    purchase_year,
    purchase_month

SELECT
    order_purchase_timestamp
FROM
    olist_orders_dataset
ORDER BY
    order_purchase_timestamp ASC,
    order_id ASC
LIMIT
    5;


-- 14. Subqueries
-- Q1: Find payment rows whose payment_value is greater than the average payment_value for their payment_type.
-- Q2: Return customer IDs for customers whose order count is greater than the average order count per customer.

SELECT
    payment_value,
    payment_type
FROM
    olist_order_payments_dataset AS p
WHERE
    payment_value > (
        SELECT
            AVG(payment_value)
        FROM
            olist_order_payments_dataset AS avg_p
        WHERE
            avg_p.payment_type = p.payment_type
    );

WITH customer_order_counts AS (
    SELECT
        customer_id,
        COUNT(*) AS order_count
    FROM
        olist_orders_dataset
    GROUP BY
        customer_id
)
SELECT
    customer_id,
    order_count
FROM
    customer_order_counts
WHERE
    order_count > (
        SELECT
            AVG(order_count)
        FROM
            customer_order_counts
    );



-- 15. Common table expressions (CTEs)
-- Q1: Use a CTE to select delivered orders, then count them by customer_state using olist_customers_dataset.
-- Q2: Use CTEs to calculate total payment_value per order, then return the five orders with the largest totals.

WITH delivered_orders AS (
    SELECT
        customer_id
    FROM
        olist_orders_dataset
    WHERE
        order_status = 'delivered'
)
SELECT
    c.customer_state,
    COUNT(*) AS order_count
FROM
    delivered_orders AS d
JOIN olist_customers_dataset AS c
    ON d.customer_id = c.customer_id
GROUP BY
    c.customer_state
ORDER BY
    order_count DESC;



WITH total_payments AS (
    SELECT
        order_id,
        SUM(payment_value) AS total_payment_value
    FROM
        olist_order_payments_dataset
    GROUP BY
        order_id
)
SELECT
    order_id,
    total_payment_value
FROM
    total_payments
ORDER BY
    total_payment_value DESC
LIMIT 5;