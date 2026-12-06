-- =============================================================
-- SQL SELECT DISTINCT
-- =============================================================
-- SELECT DISTINCT returns only unique values from a column.
-- It removes duplicate values while preserving one copy of each
-- distinct value.


-- -------------------------------------------------------------
-- General syntax
-- -------------------------------------------------------------
-- SELECT DISTINCT column1, column2, ...
-- FROM table_name;


-- -------------------------------------------------------------
-- Example 1: Count countries without removing duplicates
-- -------------------------------------------------------------
-- This counts every non-NULL Country value in the table.

SELECT COUNT(Country) AS without_distinct
FROM customers;


-- -------------------------------------------------------------
-- Example 2: Select all unique country values
-- -------------------------------------------------------------

SELECT DISTINCT Country
FROM customers;


-- =============================================================
-- Challenge: SELECT DISTINCT
-- =============================================================
-- Instructions:
-- 1. Select the Country column from the Customers table.
-- 2. Return each country only once.
-- 3. The result should contain 21 rows and 1 column.

SELECT DISTINCT Country
FROM customers;