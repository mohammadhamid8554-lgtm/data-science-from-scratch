-- =============================================================
-- SQL WHERE Clause
-- =============================================================
-- The WHERE clause filters records based on a condition.
-- It can be used with SELECT, UPDATE, DELETE, and other statements.


-- 1. Basic WHERE clause
-- Retrieve all customers from Brazil.
SELECT *
FROM customers
WHERE Country = 'Brazil';


-- 2. WHERE clause syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE condition;


-- 3. Filtering text and numeric values
-- Text values are normally written in single quotes.
-- Numeric values should not be enclosed in quotes.

-- Retrieve the customer with CustomerID 1.
SELECT *
FROM customers
WHERE CustomerID = 1;


-- 4. WHERE with comparison operators
-- Retrieve customers with a CustomerID greater than 80.
SELECT *
FROM customers
WHERE CustomerID > 80;


-- 5. WHERE with the BETWEEN operator
-- Retrieve customers with a CustomerID from 60 through 70.
SELECT *
FROM customers
WHERE CustomerID BETWEEN 60 AND 70;


-- 6. WHERE with UPDATE
-- Change the city to London for customers currently in Mexico.
UPDATE customers
SET City = 'London'
WHERE City = 'Mexico';


-- 7. Retrieve distinct country values
SELECT DISTINCT Country
FROM customers;


-- Exercise: Select Mexican customers
-- Retrieve the CustomerName and City columns for customers
-- whose Country is 'Mexico'. The result should contain 5 rows.
SELECT CustomerName,
       City
FROM customers
WHERE Country = 'Mexico';

