-- SQL aggregate functions calculate a single value from a set of values.
-- They are often used with GROUP BY to return a result for each group.
-- MIN() and MAX() return the smallest and largest values.
-- COUNT() counts rows; SUM() and AVG() calculate a total and average.
-- Aggregate functions ignore NULL values, except COUNT(*).

-- The SQL MIN() Function
-- The MIN() function returns the smallest value of the selected column.
-- The MIN() function works with numeric, string, and date data types.
-- MIN() Example:

SELECT
    MIN(price) 
FROM
    products;


-- Set Column Name (Alias)
-- When using MIN(), the returned column will not have a name.
-- Use the AS keyword to give the column a descriptive name:

SELECT
    MIN(price) AS SmallestPrice
FROM 
    products;

-- Use MIN() with Date Column
-- The following SQL returns the earliest BirthDate in the BirthDate column, in the Employees table:


SELECT 
    MIN(BirthDate) AS EarlistBirthdate
FROM
    employees;


-- Use MIN() with GROUP BY
-- Here we use the MIN() function and the GROUP BY clause, to return the smallest price for each category in the Products table:

SELECT
    MIN(price) AS SmallestPrice, CategoryID
FROM
    products
GROUP BY
    `CategoryID`;


-- Challenge: MIN()
-- Test your understanding of SQL MIN() by completing a small coding challenge.

-- Instructions
-- Use MIN() to find the smallest Price and name the result LowestPrice
-- Read it from the Products table
-- Only include rows where CategoryID is 2
-- The result should show 1 row and 1 column.


SELECT
    MIN(price) AS LowestPrice
FROM
    products
WHERE
    CategoryID = 2;


-- The SQL MAX() Function
-- The MAX() function returns the largest value of the selected column.
-- The MAX() function works with numeric, string, and date data types.
-- Example:

SELECT
    MAX(price)
FROM
    products;

-- MAX() Syntax
-- SELECT MAX(column_name)
-- FROM table_name
-- WHERE condition;

-- Set Column Name (Alias)
-- When you use MAX(), the returned column will not have a name.
-- Use the AS keyword, to give the column a descriptive name:

SELECT
    MAX(price) AS HighestPrice
FROM
    products;

-- Use MAX() with Date Column
-- The following SQL returns the latest BirthDate in the BirthDate column, in the Employees table:

SELECT
    MAX(BirthDate) AS LatestBirthDate
FROM
    employees;

-- Use MAX() with GROUP BY
-- Here we use the MAX() function and the GROUP BY clause, to return the highest price for each category in the Products table:

SELECT
    MAX(price) AS HighestPrice, CategoryID
FROM
     products
GROUP BY
    CategoryID;

-- Challenge: MAX()
-- Test your understanding of SQL MAX() by completing a small coding challenge.
--
-- Instructions
-- Use MAX() to find the largest Price and name the result HighestPrice
-- Read it from the Products table
-- Only include rows where CategoryID is 2
-- The result should show 1 row and 1 column.

SELECT
    MAX(price) AS HighestPrice
FROM
    products
WHERE
    CategoryID = 2;


-- The COUNT() function counts rows that match a specified criterion.
-- COUNT() syntax:
-- SELECT COUNT([DISTINCT] column_name | *)
-- FROM table_name
-- WHERE condition;
-- COUNT(*) counts all rows, including rows with NULL values.
-- COUNT(column_name) counts only non-NULL values in the specified column.
-- COUNT(DISTINCT column_name) counts only unique, non-NULL values in the column.


-- Using COUNT(*)
-- The following SQL uses COUNT(*), and counts the total number of rows in the "Products" table (will include NULL values):

SELECT
    COUNT(*)
FROM
    products;

-- Using COUNT(column_name)
-- The COUNT(column_name) counts all non-null values in the specified column.
-- The following SQL counts all non-null values of the "ProductName" column:


SELECT
    COUNT(ProductName)
FROM
    products;


-- Unfortunately the Products table does not have any NULL values, but we can fix that. Run the SQL statement below, and re-run the example above to see the result.4

UPDATE 
    products
SET 
    `ProductName`  = NULL
WHERE 
    `ProductName` = 'Chang';



-- Using COUNT(DISTINCT column_name)
-- You can ignore duplicates by using the DISTINCT keyword.
-- The COUNT(DISTINCT column_name) counts only the unique, non-null values in the column.
-- If DISTINCT is specified, rows with the same value for the specified column will be counted as one.
-- The following SQL counts the unique, non-null values of the "Price" column:


SELECT
    COUNT(DISTINCT Price) AS UniquePriceCount
FROM
    products;

-- Add a WHERE Clause
-- You can add a WHERE clause to specify conditions:

SELECT
    COUNT(ProductID)
FROM
    products
WHERE
    Price > 20;

-- Use an Alias
-- When using COUNT(), the returned column will not have a name. Use the AS keyword to give the column a descriptive name.


SELECT
    COUNT(*) AS NumberOfRecords
FROM
    products;


-- Use COUNT() with GROUP BY
-- Here we use the COUNT() function and the GROUP BY clause, to return the number of records for EACH category in the "Products" table:


SELECT
    COUNT(*) AS NumberOfRecords, CategoryID
FROM
    products
GROUP BY
    `CategoryID`;



-- Challenge: COUNT()
-- Test your understanding of SQL COUNT() by completing a small coding challenge.

-- Instructions
-- Use COUNT() to count the rows and name the result TotalCustomers
-- Read it from the Customers table
-- Only include rows where Country is 'Germany'
-- The result should show 1 row and 1 column.


SELECT
    COUNT(*) AS TotalCustomers
FROM
    customers
WHERE
    Country = 'Germany';


-- The SQL SUM() Function
-- The SUM() function is used to calculate the total sum of values within a numeric column.
-- The SUM() function ignores NULL values in the column.
-- The following SQL returns the sum of the Quantity field in the "OrderDetails" table:
SELECT 
    SUM(Quantity)
FROM
    OrderDetails;

-- SUM() Syntax
-- SELECT SUM(column_name)
-- FROM table_name
-- WHERE condition;

-- Add a WHERE Clause
-- You can add a WHERE clause to specify conditions.
-- The following SQL returns the sum of the Quantity field for the product with ProductID = 11, in the "OrderDetails" table:

SELECT
    SUM(Quantity)
FROM
    OrderDetails
WHERE
    `ProductID` = 11;

-- Use an Alias
-- Give the summarized column a name by using the AS keyword.


SELECT
    SUM(Quantity) AS Total 
FROM 
    OrderDetails;

-- Use SUM() with GROUP BY
-- Here we use the SUM() function and the GROUP BY clause, to return the Quantity for EACH OrderID in the "OrderDetails" table:

SELECT
    OrderID, SUM(Quantity) AS TotalQuantity
FROM
    OrderDetails
GROUP BY 
    `OrderID`;


-- SUM() With an Expression
-- The parameter inside the SUM() function can also be an expression.
-- If we assume that each product in the "OrderDetails" table costs 10 dollars, we can find the total earnings in dollars by multiply each quantity with 10:

SELECT
    SUM(`Quantity` * 10)
FROM
    OrderDetails;


-- We can also join the "OrderDetails" table with the "Products" table to find the actual price, instead of assuming it is 10 dollars:

SELECT
    SUM(Price * Quantity) AS TotalQuantity
FROM
    OrderDetails
LEFT JOIN
    products ON OrderDetails.ProductID = products.ProductID;

-- Challenge: SUM()
-- Test your understanding of SQL SUM() by completing a small coding challenge.
-- Instructions
-- Use SUM() to add up the Quantity values and name the result TotalQuantity
-- Read it from the OrderDetails table
-- Only include rows where ProductID is 11
-- The result should show 1 row and 1 column.

SELECT
    SUM(Quantity)
FROM
    OrderDetails
WHERE
    ProductID = 11;