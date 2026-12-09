-- DELETE statement
-- Removes rows from a table. Use WHERE to target specific rows.
-- Caution: omitting WHERE deletes every row in the table.

-- Syntax:
-- DELETE FROM table_name
-- WHERE condition;

use shopdb;

show TABLES;
-- Delete a specific customer
DELETE FROM customers
WHERE CustomerName = 'Alfreds Futterkiste';

-- Delete all rows from a table (use with care)
-- DELETE FROM customers;

-- DROP TABLE removes the table itself, including its structure and data.
-- Unlike DELETE, it does not keep the table structure.
-- DROP TABLE customers;

-- Practice questions and answers

-- 1. Write a DELETE statement to remove the customer with CustomerID 10.
DELETE FROM customers
WHERE CustomerID = 10;

-- 2. Write a DELETE statement to remove customers located in London.
DELETE FROM customers
WHERE City = 'London';

-- 3. What happens when DELETE is run without a WHERE clause?
-- Answer: All rows in the specified table are deleted.

-- 4. How does DELETE FROM customers differ from DROP TABLE customers?
-- Answer: DELETE FROM customers removes rows but keeps the table structure.
-- DROP TABLE customers removes the table itself, including its structure and data.

