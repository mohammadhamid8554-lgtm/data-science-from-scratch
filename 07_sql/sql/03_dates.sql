USE shopdb;

-- Inspect the tables available in the current database.
SHOW TABLES;


/* ========================================================================
   SQL DATES
   ========================================================================

   Working with dates requires an INSERT or SELECT format that matches the
   corresponding database column.

   ------------------------------------------------------------------------
   MySQL date and time data types
   ------------------------------------------------------------------------
   DATE       YYYY-MM-DD
   DATETIME   YYYY-MM-DD HH:MI:SS
   TIMESTAMP  YYYY-MM-DD HH:MI:SS
   TIME       HH:MI:SS
   YEAR       YYYY or YY

   ------------------------------------------------------------------------
   SQL Server date and time data types
   ------------------------------------------------------------------------
   DATE          YYYY-MM-DD
   DATETIME      YYYY-MM-DD HH:MI:SS
   SMALLDATETIME YYYY-MM-DD HH:MI:SS
   TIME          HH:MI:SS
   TIMESTAMP     A unique number

   Date and time data types are defined when a table column is created.
   ======================================================================== */


/* ------------------------------------------------------------------------
   1. REVIEWING DATE VALUES
   ------------------------------------------------------------------------ */

-- View a sample order record.
SELECT
    `OrderID`,
    `OrderDate`
FROM
    orders
LIMIT
    1;

-- Filter orders by an exact date.
SELECT
    *
FROM
    orders
WHERE
    `OrderDate` = '1996-07-04';

-- Return each distinct order date.
SELECT DISTINCT
    `OrderDate`
FROM
    orders;


/* ------------------------------------------------------------------------
   2. MYSQL DATE AND TIME FUNCTIONS
   ------------------------------------------------------------------------

   Data science use cases:
   - Create time-based features for machine learning models.
   - Group observations into daily, monthly, or yearly periods.
   - Measure durations between events.
   - Filter records within a specific date range.
   - Analyze trends and seasonality in time-series data.

   Data type guidance:
   - DATE: A calendar date, such as an order date or birthday.
   - DATETIME: A date with an exact time.
   - TIMESTAMP: When a record was added or updated.
   - YEAR: A year value only, such as 2025 or 2026.
   ------------------------------------------------------------------------ */

-- 2.1. Retrieve the current date and time.
SELECT
    NOW() AS current_datetime;

-- 2.2. Retrieve the current date.
SELECT
    CURDATE() AS current_date;

-- 2.3. Retrieve the current time.
SELECT
    CURTIME() AS current_time;


/* ------------------------------------------------------------------------
   3. DATE EXTRACTION
   ------------------------------------------------------------------------ */

-- Convert or extract the date portion of an order timestamp.
SELECT
    o.`OrderID`,
    DATE(o.`OrderDate`) AS order_date
FROM
    orders AS o
ORDER BY
    order_date DESC;

-- Extract the day component from the order date.
SELECT
    o.`OrderID`,
    EXTRACT(DAY FROM o.`OrderDate`) AS order_day
FROM
    orders AS o
ORDER BY
    order_day DESC;

-- Extract the year component from the order date.
SELECT
    o.`OrderID`,
    EXTRACT(YEAR FROM o.`OrderDate`) AS order_year
FROM
    orders AS o;
