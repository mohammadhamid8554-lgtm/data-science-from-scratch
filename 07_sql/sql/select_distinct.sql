-- The SQL SELECT DISTINCT Statement
-- The SELECT DISTINCT statement is used to return only distinct (unique) values.
--
-- In a table, a column may contain several duplicate values - and sometimes you want to list only the unique values.

-- SELECT DISTINCT Country FROM customers;

-- SELECT DISTINCT Syntax
-- SELECT DISTINCT column1, column2, ...
-- FROM table_name;

-- SELECT Example Without DISTINCT
-- If you omit the DISTINCT keyword, the SQL statement returns the "Country" value from all the records of the "Customers" table:

SELECT COUNT(Country) AS without_distinct
FROM customers;

SELECT DISTINCT Country
FROM customers;

-- Challenge: SELECT DISTINCT
-- Test your understanding of SQL SELECT DISTINCT by completing a small coding challenge.

-- Instructions
-- Select the Country column from the Customers table
-- Return each country only once, with DISTINCT
-- The result should show 21 rows and 1 column.

SELECT DISTINCT Country 
FROM customers;