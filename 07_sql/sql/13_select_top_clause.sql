-- SQL SELECT TOP Clause
-- ---------------------
-- Limits the number of rows returned. The syntax varies by database system.
-- The queries below are examples; run only those supported by your database.

-- SQL Server / MS Access: return the first 3 rows.
SELECT TOP 3 *
FROM Customers;

-- SQL Server / MS Access syntax:
-- SELECT TOP number [PERCENT] column_name(s)
-- FROM table_name
-- WHERE condition;

-- MySQL syntax:
-- SELECT column_name(s)
-- FROM table_name
-- WHERE condition
-- LIMIT number;

-- Oracle 12+ syntax:
-- SELECT column_name(s)
-- FROM table_name
-- ORDER BY column_name(s)
-- FETCH FIRST number ROWS ONLY;

-- MySQL: return 3 rows.
SELECT *
FROM Customers
LIMIT 3;

-- SQL Server / MS Access: return the first 50 percent of rows.
SELECT TOP (50) PERCENT *
FROM Customers;

-- MySQL: return up to 3 customers from Germany.
SELECT *
FROM Customers
WHERE Country = 'Germany'
LIMIT 3;

-- MySQL: return 3 customers in descending CustomerName order.
SELECT *
FROM Customers
ORDER BY CustomerName DESC
LIMIT 3;

-- MySQL: return the 5 most expensive products.
-- Use ProductID as a secondary sort key to break price ties.
SELECT ProductName, Price
FROM Products
ORDER BY Price DESC, ProductID ASC
LIMIT 5;



