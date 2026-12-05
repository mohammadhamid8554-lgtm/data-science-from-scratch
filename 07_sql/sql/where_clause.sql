-- The SQL WHERE Clause
-- The WHERE clause is used to filter records.

-- The WHERE clause is used to extract only those records that fulfill a specific condition.

-- Here we select all customers from Mexico

SELECT * FROM customers 
WHERE Country = 'Brazil';

SELECT DISTINCT Country FROM customers;

-- WHERE Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE condition;
-- Note: The WHERE clause is not only used in SELECT statements, it is also used in UPDATE, DELETE, etc.

UPDATE customers
SET City = 'London'
WHERE City = 'Mexico';

-- Text Fields vs. Numeric Fields
-- SQL requires single quotes around text values (most database systems will also allow double quotes).
-- However, numeric fields should not be enclosed in quotes:

SELECT * FROM customers
WHERE `CustomerID` = 1;

-- Operators in The WHERE Clause
-- You can use other operators than the = operator to filter the search.

SELECT * FROM customers
WHERE `CustomerID` > 80;

SELECT * FROM customers 
WHERE `CustomerID` BETWEEN 60 AND 70;

-- Instructions
-- Select the CustomerName and City columns from the Customers table
-- Keep only the customers whose Country is 'Mexico'
-- The result should show 5 rows and 2 columns.


SELECT  CustomerName, City FROM customers 
WHERE Country = 'Mexico';

