use shopdb;

-- The SQL CASE Expression
-- A CASE expression returns a different result for each specified condition.
-- It checks conditions in order, returns the first matching result, and stops checking.
-- If no condition matches, it returns the ELSE value; with no ELSE, it returns NULL.

-- CASE Syntax
-- CASE
--   WHEN condition1 THEN result1
--   WHEN condition2 THEN result2
--   WHEN conditionN THEN resultN
--   ELSE default_result
-- END;

SELECT
    ProductName,
    Price,
CASE 
    WHEN Price < 20  THEN  'Low Cost'
    WHEN Price BETWEEN 20 AND 50 THEN 'Medium Cost' 
    ELSE  'High Cost'
END AS PriceCategory

FROM
    products;