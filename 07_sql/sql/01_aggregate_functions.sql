-- Aggregate functions return one value from multiple rows.
-- NULL values are ignored except by COUNT(*).


-- ===================== MIN() =====================
-- Returns the smallest value.

SELECT
    MIN(price) AS SmallestPrice
FROM
    products;

-- Find the earliest birth date.
SELECT
    MIN(BirthDate) AS EarliestBirthDate
FROM
    employees;

-- Return the smallest price in each category.
SELECT
    CategoryID,
    MIN(price) AS SmallestPrice
FROM
    products
GROUP BY
    CategoryID;

-- Challenge: Find the lowest price in category 2.
SELECT
    MIN(price) AS LowestPrice
FROM
    products
WHERE
    CategoryID = 2;


-- ===================== MAX() =====================
-- Returns the largest value.

SELECT
    MAX(price) AS HighestPrice
FROM
    products;

-- Find the latest birth date.
SELECT
    MAX(BirthDate) AS LatestBirthDate
FROM
    employees;

-- Return the highest price in each category.
SELECT
    CategoryID,
    MAX(price) AS HighestPrice
FROM
    products
GROUP BY
    CategoryID;

-- Challenge: Find the highest price in category 2.
SELECT
    MAX(price) AS HighestPrice
FROM
    products
WHERE
    CategoryID = 2;


-- ===================== COUNT() =====================
-- Counts rows or non-NULL values.

-- COUNT(*) includes every row.
SELECT
    COUNT(*) AS NumberOfRecords
FROM
    products;

-- COUNT(column) includes only non-NULL values.
SELECT
    COUNT(ProductName) AS ProductNameCount
FROM
    products;

-- Count only unique, non-NULL prices.
SELECT
    COUNT(DISTINCT Price) AS UniquePriceCount
FROM
    products;

-- Count products with a price above 20.
SELECT
    COUNT(ProductID) AS ProductsAbove20
FROM
    products
WHERE
    Price > 20;

-- Count records in each category.
SELECT
    CategoryID,
    COUNT(*) AS NumberOfRecords
FROM
    products
GROUP BY
    CategoryID;

-- Challenge: Count German customers.
SELECT
    COUNT(*) AS TotalCustomers
FROM
    customers
WHERE
    Country = 'Germany';


-- ===================== SUM() =====================
-- Calculates the total of a numeric column.

-- Return the total ordered quantity.
SELECT
    SUM(Quantity) AS TotalQuantity
FROM
    OrderDetails;

-- Return the quantity for product 11.
SELECT
    SUM(Quantity) AS Product11Quantity
FROM
    OrderDetails
WHERE
    ProductID = 11;

-- Return the total quantity for each order.
SELECT
    OrderID,
    SUM(Quantity) AS TotalQuantity
FROM
    OrderDetails
GROUP BY
    OrderID;

-- Calculate a total using an expression.
SELECT
    SUM(Quantity * 10) AS EstimatedTotal
FROM
    OrderDetails;

-- Calculate the total value using product prices.
SELECT
    SUM(Price * Quantity) AS TotalValue
FROM
    OrderDetails
LEFT JOIN
    products ON OrderDetails.ProductID = products.ProductID;

-- Challenge: Sum the quantity for product 11.
SELECT
    SUM(Quantity) AS TotalQuantity
FROM
    OrderDetails
WHERE
    ProductID = 11;


-- ===================== AVG() =====================
-- Calculates the average of a numeric column.

-- Return the average price rounded to three decimal places.
SELECT
    ROUND(AVG(Price), 3) AS AveragePrice
FROM
    products;

-- Return the average price for category 1.
SELECT
    AVG(Price) AS AveragePrice
FROM
    products
WHERE
    CategoryID = 1;

-- List products priced above the overall average.
SELECT
    *
FROM
    products
WHERE
    Price > (SELECT AVG(Price) FROM products);

-- Return the average price in each category.
SELECT
    CategoryID,
    AVG(Price) AS AveragePrice
FROM
    products
GROUP BY
    CategoryID;

-- Challenge: Find the average price in category 2.
SELECT
    AVG(Price) AS AveragePrice
FROM
    products
WHERE
    CategoryID = 2;