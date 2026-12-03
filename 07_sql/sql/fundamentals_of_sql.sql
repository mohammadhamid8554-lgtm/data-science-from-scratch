-- To Create a Database

CREATE DATABASE  IF NOT EXISTS shopdb;
-- Select the current database

USE shopdb;
 
 -- Delete Database

 DROP DATABASE shopdb;

 -- Create tables

CREATE TABLE customers(
    customer_id   INT,
    customer_name VARCHAR(100) NOT NULL,
    email         VARCHAR(100) UNIQUE,
    CONSTRAINT primary_key PRIMARY KEY (customer_id)
);


-- Delete tables

DROP TABLE IF EXISTS customers;

-- Remove table contents

TRUNCATE TABLE customers;

-- Update tables

ALTER TABLE customers
ADD COLUMN phone VARCHAR(20);


-- Practice part

DESCRIBE customers;

SELECT COUNT(full_name) FROM customers
WHERE full_name IS  NOT NULL;


SELECT customer_id, city, signup_date FROM customers
WHERE city IS NULL;
