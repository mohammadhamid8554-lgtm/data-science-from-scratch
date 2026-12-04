 -- SQL SELECT Statement
-- The SELECT statement retrieves data from a database.

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name;

-- Example: Select customer names and cities
SELECT
    CustomerName,
    City
FROM
    Customers;

-- Demo Database
-- We will use Customers table

-- Challenge: SELECT
-- Test your understanding of SQL SELECT by completing a small coding challenge.

-- Instructions
-- Select only the CustomerName and City columns
-- Read them from the Customers table
-- The result should show 91 rows and 2 columns.

SELECT CustomerName, City 
FROM customers;