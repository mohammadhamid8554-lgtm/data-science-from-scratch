-- NULL Values
-- -----------------------------------------------------------------------------
-- NULL represents missing, unknown, or inapplicable data. It is not an actual
-- value. Optional fields may be stored as NULL when no value is provided.
--
-- NULL cannot be tested with comparison operators (=, <, <>). Use IS NULL or
-- IS NOT NULL instead.

-- Find rows where a column contains NULL:
-- SELECT column_names
-- FROM table_name
-- WHERE column_name IS NULL;

-- Find rows where a column does not contain NULL:
-- SELECT column_names
-- FROM table_name
-- WHERE column_name IS NOT NULL;


-- Find customers whose Address is NULL
-- -----------------------------------------------------------------------------

SELECT 
    * 
FROM
    customers
WHERE 
    `Address` IS NULL;


-- Find customers whose Address is not NULL
-- IS NOT NULL checks for a value; it does not necessarily mean the value is
-- non-empty (an empty string is different from NULL).
-- -----------------------------------------------------------------------------

SELECT 
    *
FROM
    customers
WHERE 
    `Address` IS NOT NULL;