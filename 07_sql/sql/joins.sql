-- ============================================================
-- SQL JOINS
-- ============================================================

USE shopdb;

SHOW TABLES;


-- ============================================================
-- JOIN OVERVIEW
-- ============================================================
-- INNER JOIN: Returns only matching rows from both tables.
-- LEFT JOIN:  Returns all rows from the left table and matching rows
--              from the right table.
-- RIGHT JOIN: Returns all rows from the right table and matching rows
--              from the left table.
-- FULL JOIN:  Returns all rows when a match exists in either table.
--             MySQL does not support FULL JOIN directly; use UNION of
--             LEFT JOIN and RIGHT JOIN instead.


-- ============================================================
-- 1. BASIC JOIN
-- ============================================================
-- The JOIN clause is used to combine rows from two or more tables, based on a related column between them.
--
-- Here are the different types of JOINs in SQL:
--
-- (INNER) JOIN: Returns only rows that have matching values in both tables
-- LEFT (OUTER) JOIN: Returns all rows from the left table, and only the matched rows from the right table
-- RIGHT (OUTER) JOIN: Returns all rows from the right table, and only the matched rows from the left table
-- FULL (OUTER) JOIN: Returns all rows when there is a match in either the left or right table

SELECT
    orders.`OrderID`,
    customers.`CustomerName`,
    orders.`OrderDate`
FROM
    orders
INNER JOIN
    customers
    ON orders.`CustomerID` = customers.`CustomerID`;

-- Challenge: Joins
-- Test your understanding of SQL Joins by completing a small coding challenge.
-- Instructions
-- Select ProductName from Products and CategoryName from Categories
-- Join the two tables with JOIN
-- Match the rows on the CategoryID column
-- The result should show 77 rows and 2 columns.

SELECT
    products.`ProductName`,
    categories.`CategoryName`
FROM
    products
INNEr JOIN
    categories
    ON  products.`CategoryID` = categories.`CategoryID`;





-- SQL INNER JOIN
-- INNER JOIN returns only rows with matching values in both tables.
-- JOIN can be used as shorthand because INNER JOIN is the default join type.
-- Syntax: FROM table1 JOIN table2 ON table1.column_name = table2.column_name
-- The ON keyword specifies the column-based matching condition between the tables.


SELECT
    products.`ProductName`,
    products.`ProductName`,
    categories.`CategoryName`
FROM
    products
INNER JOIN
    categories
    ON products.`CategoryID` = categories.`CategoryID`;

-- Naming the Columns
-- It is a good practice to also include the table name when specifying columns in SQL joins:


-- JOIN or INNER JOIN
-- JOIN and INNER JOIN will return the same result.
-- INNER is the default join type for JOIN, so when you write JOIN the parser actually writes INNER JOIN.
-- Example
-- JOIN is the same as INNER JOIN:

SELECT
    products.`ProductID`,
    products.`ProductName`,
    categories.`CategoryName`
FROM
    products
JOIN
    categories
    ON products.`CategoryID` = categories.`CategoryID`;



-- JOIN Multiple Tables
-- You can join more than two tables by adding multiple INNER JOIN clauses in your query.

-- The following SQL selects all orders with customer and shipper information:


SELECT
    orders.`OrderID`,
    customers.`CustomerName`,
    shippers.`ShipperName`
FROM
    orders
INNER JOIN customers
ON orders.`CustomerID` = customers.`CustomerID`
INNER JOIN shippers
ON orders.`ShipperID` = shippers.`ShipperID`;



-- Challenge: INNER JOIN
-- Test your understanding of SQL INNER JOIN by completing a small coding challenge.
--
-- Instructions
-- Select ProductName from Products and SupplierName from Suppliers
-- Combine the tables with INNER JOIN
-- Match the rows on the SupplierID column
-- The result should show 77 rows and 2 columns.

SELECT
    products.ProductName,
    suppliers.SupplierName
FROM
    products
INNER JOIN
    suppliers
    ON products.SupplierID = suppliers.SupplierID;



-- SQL LEFT JOIN
-- The LEFT JOIN returns all rows from the left table (table1), and only the matched rows from the right table (table2).
-- If there is no match in the right table, the result for the columns from the right table will be NULL.
-- The LEFT JOIN and LEFT OUTER JOIN keywords are equal - the OUTER keyword is optional.

SELECT
    customers.`CustomerName`,
    orders.`OrderID`
FROM
    customers
LEFT JOIN
    orders
    ON customers.`CustomerID` = orders.`CustomerID`;



SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Orders.CustomerID IS NULL;



-- Challenge: LEFT JOIN
-- Test your understanding of SQL LEFT JOIN by completing a small coding challenge.
-- Instructions
-- Select CustomerName and SupplierName
-- Use a LEFT JOIN to join Customers with Suppliers
-- Match the rows where the City columns are equal
-- The result should show 91 rows and 2 columns.


SELECT
    customers.customerName,
    suppliers.SupplierName
FROM
    customers
LEFT JOIN
    suppliers
    ON customers.City = suppliers.City;



-- SQL RIGHT JOIN
-- The RIGHT JOIN returns all rows from the right table (table2), and only the matched rows from the left table (table1).
-- If there is no match in the left table, the result for the columns from the left table will be NULL.
-- The RIGHT JOIN and RIGHT OUTER JOIN keywords are equal - the OUTER keyword is optional.

SELECT
    orders.OrderID,
    employees.LastName,
    employees.FirstName
FROM
    orders
RIGHT JOIN
    employees
    ON  orders.EmployeeID = employees.EmployeeID;



-- Challenge: RIGHT JOIN
-- Test your understanding of SQL RIGHT JOIN by completing a small coding challenge.
-- Instructions
-- Select CustomerName and SupplierName
-- Use a RIGHT JOIN to join Customers with Suppliers, so that every supplier is kept
-- Match the rows where the City columns are equal
-- The result should show 33 rows and 2 columns.


SELECT
    customers.customerName,
    suppliers.SupplierName
FROM
    customers
RIGHT JOIN
    suppliers
    ON  customers.City = suppliers.City;

-- SQL FULL JOIN
-- The FULL JOIN returns all rows when there is a match in either the left or right table.
-- If a row in the left table has no match in the right table, the result set includes the left row's data and NULL values for all columns of the right table.
-- If a row in the right table has no match in the left table, the result set includes the right row's data and NULL values for all columns of the left table
-- The FULL JOIN and FULL OUTER JOIN keywords are equal - the OUTER keyword is optional.


SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
UNION
SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;




-- SQL Self Join
-- A self join is a regular join, but the table is joined with itself.

SELECT A.CustomerName AS CustomerName1, B.CustomerName AS CustomerName2, A.City
FROM Customers A, Customers B
WHERE A.CustomerID <> B.CustomerID
AND A.City = B.City
ORDER BY A.City;
    