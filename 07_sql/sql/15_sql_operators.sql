USE shopdb;

SHOW TABLES;


-- -----------------------------------------------------------------------------
-- SQL AND Operator
-- -----------------------------------------------------------------------------

-- The WHERE clause can contain one or many AND operators.
-- The AND operator is used to filter records based on more than one condition.
-- The AND operator displays a record if all the conditions are TRUE.

SELECT
    *
FROM
    customers
WHERE
    `Country` = 'Spain'
    AND CustomerName LIKE 'G%';

-- AND Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE condition1 AND condition2 AND condition3 ...;


-- All Conditions Must Be True
-- The following SQL selects all customers where Country is "Brazil", City is
-- "Rio de Janeiro", and CustomerID is higher than 50:

SELECT
    *
FROM
    customers
WHERE
    `Country` = 'Brazil'
    AND `City` = 'Rio de Janeiro'
    AND `CustomerID` > 50;


-- AND vs. OR
-- The AND operator displays a record if all the conditions are TRUE.
-- The OR operator displays a record if any of the conditions are TRUE.


-- Combining AND and OR
-- Use parentheses to control how AND and OR conditions are evaluated.
-- Select all Spanish customers whose names start with either "G" or "R":

SELECT
    *
FROM
    customers
WHERE
    `Country` = 'Spain'
    AND (`CustomerName` LIKE 'G%' OR `CustomerName` LIKE 'R%');

-- Without parentheses, this SQL will return Spanish customers whose names start
-- with "G", plus all customers whose names start with "R", regardless of country:

SELECT
    *
FROM
    customers
WHERE
    `Country` = 'Spain'
    AND `CustomerName` LIKE 'G%'
    OR `CustomerName` LIKE 'R%';


-- AND Challenge
-- Select ProductName and Price from the Products table.
-- Keep only products where CategoryID is 1 and Price is less than 20.
-- The result should show 10 rows and 2 columns.

SELECT
    ProductName,
    Price
FROM
    products
WHERE
    CategoryID = 1
    AND Price < 20;


-- -----------------------------------------------------------------------------
-- SQL OR Operator
-- -----------------------------------------------------------------------------

-- The WHERE clause can contain one or more OR operators.
-- The OR operator is used to filter records based on more than one condition.
-- The OR operator displays a record if any of the conditions are TRUE.

-- Select all customers where country is "Germany" or "Spain":

SELECT
    *
FROM
    customers
WHERE
    `Country` = 'Germany'
    OR `Country` = 'Spain';

-- OR Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE condition1 OR condition2 OR condition3 ...;


-- At Least One Condition Must Be True
-- The following SQL selects all customers where City is "Berlin", CustomerName
-- starts with the letter "G", or Country is "Norway":

SELECT
    *
FROM
    customers
WHERE
    `City` = 'Berlin'
    OR `CustomerName` LIKE 'G%'
    OR `Country` = 'Norway';


-- AND vs. OR
-- The AND operator displays a record if all the conditions are TRUE.
-- The OR operator displays a record if any of the conditions are TRUE.


-- Combining AND and OR
-- Use parentheses to get the correct result.
-- Select all Spanish customers whose names start with either "G" or "R":

SELECT
    *
FROM
    customers
WHERE
    `Country` = 'Spain'
    AND (`CustomerName` LIKE 'G%' OR `CustomerName` LIKE 'R%');

-- Without parentheses, this SQL will return Spanish customers whose names start
-- with "G", plus all customers whose names start with "R", regardless of country:

SELECT
    *
FROM
    customers
WHERE
    `Country` = 'Spain'
    AND `CustomerName` LIKE 'G%'
    OR `CustomerName` LIKE 'R%';


-- OR Challenge
-- Select CustomerName and Country from the Customers table.
-- Keep the customers whose Country is 'Spain' or 'Italy'.
-- The result should show 8 rows and 2 columns.

SELECT
    CustomerName,
    Country
FROM
    customers
WHERE
    `Country` = 'Spain'
    OR `Country` = 'Italy';


-- -----------------------------------------------------------------------------
-- SQL NOT Operator
-- -----------------------------------------------------------------------------

-- The NOT operator is used in the WHERE clause to return all records that do not
-- match the specified criteria. It reverses the result of a condition.
-- The following SQL selects all customers that are NOT from Spain:

SELECT
    *
FROM
    customers
WHERE
    NOT `Country` = 'Spain';

-- The NOT operator can be combined with other operators to exclude data:
-- NOT LIKE
-- NOT BETWEEN
-- NOT IN
-- IS NOT NULL
-- NOT EXISTS

SELECT
    *
FROM
    customers
WHERE
    `CustomerName` NOT LIKE 'A%';

-- Select products with prices outside the inclusive 0-10 range.
SELECT
    *
FROM
    products
WHERE
    NOT `Price` BETWEEN 0 AND 10;

SELECT
    *
FROM
    customers
WHERE
    NOT `City` = 'London';

SELECT
    Country,
    City
FROM
    customers
WHERE
    NOT `Country` IN ('Poland', 'UK')
    AND NOT `City` IN ('Walla', 'London');

SELECT
    *
FROM
    customers
WHERE
    `Country` IS NOT NULL;

-- NOT Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE NOT condition;


-- NOT LIKE Operator
-- The NOT LIKE operator excludes rows that match a specified character pattern.
-- It is commonly used with two wildcards:
-- A percent sign (%) represents zero, one, or multiple characters.
-- An underscore (_) represents a single character.
-- The following SQL selects all customers that do NOT start with the letter "A":

SELECT
    *
FROM
    customers
WHERE
    `CustomerName` NOT LIKE 'A%';

SELECT
    *
FROM
    customers
WHERE
    `CustomerName` NOT LIKE 'A_';


-- NOT BETWEEN Operator
-- The NOT BETWEEN operator selects rows where a value falls outside a specified
-- inclusive range. It can be used with numeric, text, or date values.
-- The following SQL selects all customers with a CustomerID NOT between 10 and 60:

SELECT
    *
FROM
    customers
WHERE
    `CustomerID` NOT BETWEEN 10 AND 60;


-- NOT IN Operator
-- The NOT IN operator excludes rows that match any value in a specified list or
-- subquery result set.
-- The following SQL selects all customers with City NOT IN "Paris" or "London":

SELECT
    *
FROM
    customers
WHERE
    `City` NOT IN ('Paris', 'London');


-- NOT Greater Than
-- The "NOT Greater Than" condition is expressed with NOT and the greater than
-- operator (>). This example keeps customers with a CustomerID not greater than 50:

SELECT
    *
FROM
    customers
WHERE
    NOT `CustomerID` > 50;


-- NOT Less Than
-- The "NOT Less Than" condition is expressed with NOT and the less than operator
-- (<). This example keeps customers with a CustomerID not less than 50:

SELECT
    *
FROM
    customers
WHERE
    NOT `CustomerID` < 50;


-- NOT Challenge
-- Select SupplierName and Country from the Suppliers table.
-- Use NOT to leave out the suppliers whose Country is 'USA'.
-- The result should show 25 rows and 2 columns.

SELECT
    SupplierName,
    Country
FROM
    suppliers
WHERE
    NOT Country = 'USA';
