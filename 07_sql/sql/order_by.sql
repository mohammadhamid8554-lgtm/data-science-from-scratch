-- The SQL ORDER BY
-- The ORDER BY keyword is used to sort the result-set in ascending or descending order.

-- The ORDER BY keyword sorts the result-set in ascending order (ASC) by default.
-- Example: Sort the products from lowest to highest price:

use shopdb;
SELECT * FROM products
ORDER BY `Price`;

-- ORDER BY Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- ORDER BY column1, column2, ... ASC|DESC;

-- ORDER BY DESC
-- To sort the records in descending order, use the DESC keyword.


SELECT * FROM shopdb.products 
ORDER BY `Price` DESC;


-- Order Alphabetically
-- For string values, the ORDER BY keyword will sort the values in the column alphabetically:

-- Example
-- Sort the ProductName column in alphabetically order:

SELECT * FROM shopdb.products
ORDER BY `ProductName`;

-- Alphabetically DESC
-- To sort the text values in a column in a descending order, use the DESC keyword:

-- Example
-- Sort the ProductName column in descending alphabetically order:

SELECT * FROM shopdb.products
ORDER BY `ProductName` DESC;

-- ORDER BY Several Columns
-- The following SQL statement selects all customers from the "Customers" table - and sorts it by the "Country" and the "CustomerName" column.

-- This means that it sorts it first by Country, and if some records have the same Country, it sorts them by CustomerName:

-- Example
SELECT * FROM customers
ORDER BY `Country`, `CustomerName`;

-- Combine ASC and DESC
-- Combine ASC and DESC
-- The following SQL statement selects all customers from the "Customers" table, and sorts it ASCENDING by the "Country" and DESCENDING by the "CustomerName" column:

SELECT * FROM customers 
ORDER BY `Country` ASC, `CustomerName` DESC;

--Challenge: ORDER BY
-- Challenge: ORDER BY
-- Test your understanding of SQL ORDER BY by completing a small coding challenge.
--
-- Instructions
-- Select ProductName and Price from the Products table, only where CategoryID is 1
-- Sort by Price from highest to lowest
-- Break ties with ProductName in alphabetical order
-- The result should show 12 rows and 2 columns, the most expensive product first.

SELECT ProductName, Price FROM products
WHERE `CategoryID` = 1
ORDER BY `Price` DESC, `ProductName` ASC;