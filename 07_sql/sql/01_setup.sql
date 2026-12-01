-- Active: 1767446905678@@127.0.0.1@3306@spine
CREATE DATABASE spine;
USE spine;
SHOW TABLES;

CREATE TABLE customers(
    customer_id   INT,
    customer_name VARCHAR(50),
    city          VARCHAR(50),
    signup_date   DATE
);

DESCRIBE customers;     -- shows the schema, like df.inf0() in pandas


CREATE TABLE products (
    product_id       INT,
    product_name     VARCHAR(100),
    category         VARCHAR(30),
    unit_price       DECIMAL(10, 2)
);

DESCRIBE products;