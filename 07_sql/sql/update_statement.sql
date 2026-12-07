-- SQL UPDATE Statement
-- ====================
-- UPDATE modifies existing rows in a table.

-- Syntax
-- ------
-- UPDATE table_name
-- SET column1 = value1, column2 = value2, ...
-- WHERE condition;

-- Important: The WHERE clause identifies the rows to update. Without it,
-- every row in the table will be changed. Verify the condition before running
-- an UPDATE, especially on production data.


-- Update a single record
-- ----------------------
UPDATE customers
SET
    `ContactName` = 'Alfred Schmidt',
    `City` = 'Frankfurt'
WHERE `CustomerID` = 1;

-- Verify the change.
SELECT *
FROM customers
WHERE `CustomerID` = 1;


-- Update multiple records
-- -----------------------
-- This changes the contact name for every customer whose country is Mexico.
UPDATE 
    customers
SET 
    `ContactName` = 'Juan'
WHERE 
    `Country` = 'Mexico';

-- Review the affected records.
SELECT
     *
FROM
     customers
WHERE
     `Country` = 'Mexico';


-- Practice questions and solutions
-- ================================
-- 1. Update the City to 'Berlin' for the customer with CustomerID 2.

UPDATE
    customers
SET
    `City` = 'Berlin'
WHERE
    `CustomerID` = 2;

-- 2. Change the ContactName to 'Maria' for customers in Spain.

UPDATE
    customers
SET
    `ContactName` = 'Maria'
WHERE
    `Country` = 'Spain';

-- 3. Update both the City and ContactName for a customer of your choice.

UPDATE
    customers
SET
    `ContactName` = 'Tom',
    `City` = 'Mumbai'
WHERE
    `CustomerID` = 3;

-- 4. Preview the rows that would be affected by question 2.

SELECT
    *
FROM
    customers
WHERE
    `Country` = 'Spain';

-- 5. What happens if an UPDATE statement has no WHERE clause? Why is this
--    potentially dangerous?

-- Without a WHERE clause, the UPDATE changes every row in the table. This is
-- potentially dangerous because unintended data changes may affect all records.

