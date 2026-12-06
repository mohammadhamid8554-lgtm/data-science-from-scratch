-- =============================================================
-- SQL INTRODUCTION
-- =============================================================
--
-- This file contains an introduction to SQL syntax, database
-- structure, statement terminators, and commonly used commands.


-- =============================================================
-- 1. SQL SYNTAX
-- =============================================================
-- SQL statements use keywords to perform actions on a database.
-- Keywords are not case-sensitive: SELECT and select are equivalent.


-- =============================================================
-- 2. DATABASE TABLES
-- =============================================================
-- A database contains one or more tables.
-- Each table has a name and stores records (rows) of data.
-- For example: Customers or Orders.


-- =============================================================
-- 3. SEMICOLONS
-- =============================================================
-- A semicolon terminates SQL statements.
-- It is required in some database systems and separates multiple
-- statements in systems that allow them in a single call.
-- This file ends each SQL statement with a semicolon.


-- =============================================================
-- 4. SELECT EXAMPLE
-- =============================================================
-- Retrieve every record from the Customers table.
SELECT *
FROM customers;


-- =============================================================
-- 5. IMPORTANT SQL COMMANDS
-- =============================================================
-- SELECT          - Extract data from a database
-- UPDATE          - Update existing data in a database
-- DELETE          - Delete data from a database
-- INSERT INTO     - Insert new data into a database
-- CREATE DATABASE - Create a new database
-- ALTER DATABASE  - Modify a database
-- CREATE TABLE    - Create a new table
-- ALTER TABLE     - Modify a table
-- DROP TABLE      - Delete a table
-- CREATE INDEX    - Create an index (search key)
-- DROP INDEX      - Delete an index