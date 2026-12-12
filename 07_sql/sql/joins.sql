use shopdb;

SHOW TABLES;


-- The SQL JOIN Clause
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
