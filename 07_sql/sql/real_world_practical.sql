USE shopdb;

SELECT
    order_id
FROM
    olist_orders_dataset;

SELECT
    order_id, order_status
FROM
    olist_orders_dataset
WHERE
    order_status = 'delivered'
LIMIT
    10;

SELECT  
    order_id, order_status
FROM
    olist_orders_dataset
WHERE
    order_status = 'canceled'
LIMIT
    10;

SELECT
    order_id, order_status, customer_id
FROM
    olist_orders_dataset
WHERE
    order_status = 'canceled'
    AND customer_id = '3f8c8a3b0f6f0e0e8f7c7b8c5d4e3f2a'
LIMIT
    10;


SELECT
    customer_id
FROM
    olist_orders_dataset
WHERE
    customer_id = '3f8c8a3b0f6f0e0e8f7c7b8c5d4e3f2a';

SELECT customer_id
FROM olist_orders_dataset
LIMIT 1;


SELECT
    order_id, order_status
FROM
    olist_orders_dataset
WHERE
    customer_id = '9ef432eb6251297304e76186b10a928d';

SELECT
    order_id, order_purchase_timestamp
FROM
    olist_orders_dataset
ORDER BY
    order_purchase_timestamp DESC
LIMIT
    10;

SELECT
    order_id, order_purchase_timestamp
FROM
    olist_orders_dataset
ORDER BY
    order_purchase_timestamp ASC
LIMIT
    10;


SELECT
    order_id, order_purchase_timestamp
FROM
    olist_orders_dataset
WHERE
    order_status = 'delivered'
ORDER BY
    order_purchase_timestamp DESC
LIMIT
    5;

SELECT
    COUNT(order_status)
FROM
    olist_orders_dataset
