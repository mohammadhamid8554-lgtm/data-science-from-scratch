-- Active: 1767446905678@@127.0.0.1@3306@demo

-- Creating Databases
-- CREATE DATABASE creates the demo database only if it does not already exist.
CREATE DATABASE IF NOT EXISTS demo;

-- USE selects demo as the active database for the following queries.
USE demo;

-- Drop Databases
-- This example would remove the spine database and is currently disabled.
-- DROP DATABASE IF EXISTS spine;

-- Create a Table
-- CREATE TABLE defines the users table and the columns and data types it contains.
CREATE TABLE users(
    user_id   INT,
    name VARCHAR(50),
    email         VARCHAR(50),
    password   VARCHAR(50)
);

-- SHOW TABLES lists all tables available in the currently selected database.
SHOW TABLES;

-- DESCRIBE shows the column names, data types, keys, and constraints of users.
DESCRIBE users;

-- Remove all the content of a table
-- TRUNCATE removes every row from a table, while IF EXISTS is not valid MySQL syntax.
-- TRUNCATE users IF EXISTS;

-- Drop table
-- DROP TABLE removes the users table; IF EXISTS is placed after the table name incorrectly here.
DROP users IF EXISTS;

-- Data Integrity
-- Constraints define rules that protect the validity of data stored in a table.

-- This CREATE TABLE statement recreates users with required columns and a uniqueness constraint.
-- The NOT NULL constraint prevents a column from storing a missing value.
CREATE TABLE users(

    user_id   INT NOT NULL,
    name      VARCHAR(255) NOT NULL,
    emial     VARCHAR(50) NOT NULL,
    password  VARCHAR(50) NOT NULL,

    -- The constraint name is descriptive, but MySQL uses CONSTRAINT rather than CONSTRAINTS.
    CONSTRAINTS  users_email_unique UNIQUE (name, email)

);