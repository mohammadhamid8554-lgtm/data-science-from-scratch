use shopdb;

SHOW TABLES;

-- The SQL AND Operator
-- The WHERE clause can contain one or many AND operators.
--
-- The AND operator is used to filter records based on more than one condition.
-- The AND operator display a record if all the conditions are TRUE


SELECT *
FROM customers 
WHERE 
`Country` = 'Spain' AND
 CustomerName LIKE 'G%';

-- AND Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE condition1 AND condition2 AND condition3 ...;


-- All Conditions Must Be True
-- The following SQL selects all customers where Country is "Brazil" AND City is "Rio de Janeiro" AND CustomerID is higher than 50:

SELECT * 
FROM customers 
WHERE 
`Country` = 'Brazil' AND
`City` = 'Rio de Janeiro' AND
`CustomerID` > 50;


-- AND vs. OR
-- The AND operator displays a record if all the conditions are TRUE.
--
-- The OR operator displays a record if any of the conditions are TRUE.

-- Combining AND and OR
-- You can also combine AND and OR operators.
-- The following SQL selects all customers from Spain that starts with a "G" or an "R" (make sure to use parenthesis to get the correct result):
-- Example : Select all Spanish customers that starts with either "G" or "R"

SELECT * 
FROM customers
WHERE `Country` = 'Spain' AND
(`CustomerName` LIKE 'G%' OR `CustomerName` LIKE 'R%');

-- Without parenthesis, the SQL above will return all customers from Spain that starts with a "G", plus all customers that starts with an "R", regardless of the country value:

SELECT 
    *
FROM 
    customers
WHERE 

    `City` = 'Spain' AND
    `CustomerName` LIKE 'G%' OR `CustomerName` LIKE 'R%';

-- Instructions
-- Select ProductName and Price from the Products table
-- Keep only products where CategoryID is 1 and Price is less than 20
-- The result should show 10 rows and 2 columns.

SELECT
    ProductName,
    Price
FROM
    products
WHERE
    CategoryID = 1
    AND Price < 20;



-- The SQL OR Operator
-- The WHERE clause can contain one or more OR operators.
-- The OR operator is used to filter records based on more than one condition.
-- Note: The OR operator displays a record if any of the conditions are TRUE.
-- Select all customers where country is "Germany" OR "Spain"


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
-- The following SQL selects all customers where City is "Berlin", OR CustomerName starts with the letter "G", OR Country is "Norway":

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
-- You can also combine AND and OR operators.
-- The following SQL selects all customers from Spain that starts with a "G" or an "R" (make sure to use parenthesis to get the correct result):
-- Example
-- Select all Spanish customers that starts with either "G" or "R":

SELECT
    * 
FROM 
    customers
WHERE 
    `Country` = 'Spain'
    AND (`CustomerName` LIKE 'G%' OR `CustomerName` LIKE  'R%');

-- Without parentheses, this SQL will return all customers from Spain whose names start with "G",
-- plus all customers whose names start with "R", regardless of the country value:

 SELECT 
    *
 FROM 
    customers
 WHERE 
    `Country` = 'Spain'
     AND `CustomerName` LIKE 'G%'
     OR `CustomerName` LIKE 'R%';

-- Challenge: OR
-- Test your understanding of SQL OR by completing a small coding challenge.
-- Instructions
-- Select CustomerName and Country from the Customers table
-- Keep the customers whose Country is 'Spain' or 'Italy'
-- The result should show 8 rows and 2 columns.


SELECT 
    CustomerName,
    Country
FROM
    customers
WHERE
    `Country` = 'Spain'
    OR `Country` = 'Italy';
