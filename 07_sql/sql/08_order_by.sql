-- ORDER BY
-- Sorts query results in ascending (ASC) or descending (DESC) order.

-- Results are sorted in ascending order by default.
-- Example: Sort products from lowest to highest price.

USE shopdb;

SELECT *
FROM products
ORDER BY `Price`;

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- ORDER BY column1, column2, ... ASC|DESC;

-- Descending order: use DESC to sort from highest to lowest.
SELECT *
FROM shopdb.products
ORDER BY `Price` DESC;

-- Sort product names alphabetically.
SELECT *
FROM shopdb.products
ORDER BY `ProductName`;

-- Sort product names in reverse alphabetical order.
SELECT *
FROM shopdb.products
ORDER BY `ProductName` DESC;

-- Sort customers by country, then by customer name within each country.
SELECT *
FROM customers
ORDER BY `Country`, `CustomerName`;

-- Sort by country ascending and customer name descending.
SELECT *
FROM customers
ORDER BY `Country` ASC, `CustomerName` DESC;

-- Challenge: ORDER BY
-- Select ProductName and Price for products in category 1.
-- Sort by price descending, breaking ties by product name alphabetically.
-- Expected result: 12 rows and 2 columns, with the most expensive first.
SELECT ProductName, Price
FROM products
WHERE `CategoryID` = 1
ORDER BY `Price` DESC, `ProductName` ASC;