-- SQL SELECT
-- Use SELECT to retrieve data from specific columns in a table.

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name;

-- Example: Retrieve customer names and cities
SELECT
    CustomerName,
    City
FROM Customers;

-- Challenge: Select only CustomerName and City from Customers.
-- Expected result: 91 rows and 2 columns.
SELECT
    CustomerName,
    City
FROM Customers;


USE shopdb;

SELECT
    order_id, order_status
FROM
    olist_orders_dataset 
LIMIT 10;

