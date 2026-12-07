# SQL for Data Science

SQL is used to retrieve, clean, aggregate, combine, and validate data stored in relational databases. It is especially useful for producing analysis-ready datasets.

## 1. SQL and Database Fundamentals

### Database

A database is an organized collection of data managed by a database system.

### Relational database

A relational database stores data in tables. Tables are connected by keys.

Common database systems include SQLite, PostgreSQL, MySQL, SQL Server, and Oracle.

### Table, row, and column

- **Table**: a collection of related records
- **Row**: one record
- **Column**: one variable or attribute
- **Schema**: table names, column names, data types, and constraints
- **Primary key**: uniquely identifies each row
- **Foreign key**: references a primary key in another table

Example:

```sql
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT,
    signup_date DATE
);
```

### Data types

Common portable data types:

| Type | Typical use |
| --- | --- |
| `INTEGER` | IDs and counts |
| `REAL` / `FLOAT` | approximate numbers |
| `NUMERIC` / `DECIMAL(p,s)` | exact values such as money |
| `TEXT` / `VARCHAR(n)` | text |
| `BOOLEAN` | true/false values |
| `DATE` | calendar date |
| `TIMESTAMP` / `DATETIME` | date and time |

Use `DECIMAL` or integer cents for financial calculations. Avoid floating-point types when exact values are required.

## 2. Core Query Structure

```sql
SELECT
FROM
JOIN
WHERE
GROUP BY
HAVING
ORDER BY
LIMIT
```

Logical processing order:

```text
FROM -> JOIN -> WHERE -> GROUP BY -> HAVING -> SELECT -> DISTINCT -> ORDER BY -> LIMIT
```

Example:

```sql
SELECT
    city,
    COUNT(*) AS customer_count
FROM customers
WHERE signup_date >= '2025-01-01'
GROUP BY city
HAVING COUNT(*) >= 10
ORDER BY customer_count DESC
LIMIT 20;
```

## 3. SELECT and Filtering

### Selecting columns

```sql
SELECT customer_id, name
FROM customers;

SELECT *
FROM customers;
```

Avoid `SELECT *` in production analysis. Select only required columns for clarity and performance.

### Aliases

```sql
SELECT
    name AS customer_name,
    city AS location
FROM customers;
```

### DISTINCT

```sql
SELECT DISTINCT city
FROM customers;
```

Use `COUNT(DISTINCT column)` for an approximate or exact count of unique values, depending on database support.

### WHERE

```sql
SELECT *
FROM customers
WHERE city = 'London';
```

Common operators:

| Operator | Example |
| --- | --- |
| `=`, `<>`, `!=` | `city = 'London'` |
| `>`, `>=`, `<`, `<=` | `age >= 18` |
| `AND`, `OR`, `NOT` | `age >= 18 AND city = 'London'` |
| `BETWEEN` | `age BETWEEN 18 AND 30` |
| `IN` | `city IN ('London', 'Paris')` |
| `LIKE` | `name LIKE 'A%'` |
| `IS NULL`, `IS NOT NULL` | `city IS NULL` |

Use parentheses to make mixed `AND`/`OR` conditions unambiguous.

```sql
WHERE (city = 'London' OR city = 'Paris')
  AND signup_date >= '2025-01-01';
```

### Pattern matching

- `%` matches zero or more characters
- `_` matches exactly one character

```sql
WHERE name LIKE 'A%'     -- starts with A
WHERE name LIKE '%son'   -- ends with son
WHERE name LIKE '___'    -- exactly three characters
```

Some databases support regular expressions, but syntax varies.

### Sorting and limiting

```sql
SELECT *
FROM sales
ORDER BY revenue DESC, order_date ASC;

SELECT *
FROM sales
LIMIT 100;

-- SQL Server
SELECT TOP 100 *
FROM sales;
```

PostgreSQL and SQLite support `LIMIT`; SQL Server uses `TOP`.

## 4. NULL Handling

`NULL` means unknown or missing. It is not the same as zero or an empty string.

```sql
WHERE city IS NULL;
WHERE city IS NOT NULL;
```

Aggregate functions generally ignore `NULL`:

```sql
COUNT(*)          -- counts rows
COUNT(city)       -- counts non-NULL city values
AVG(revenue)      -- averages non-NULL revenue values
SUM(revenue)      -- totals non-NULL revenue values
```

Replace or label missing values with `COALESCE`:

```sql
SELECT COALESCE(city, 'Unknown') AS city
FROM customers;
```

Use `NULLIF` to convert a known missing value into `NULL`:

```sql
SELECT NULLIF(discount, 0) AS discount
FROM sales;
```

Comparisons to `NULL` do not produce true or false. Always use `IS NULL` or `IS NOT NULL`.

## 5. Data Cleaning in SQL

### Removing extra whitespace

```sql
SELECT TRIM(name) AS name
FROM customers;
```

`LTRIM` and `RTRIM` remove whitespace from the left or right in supported databases.

### Changing text case

```sql
SELECT LOWER(city) AS city_lower,
       UPPER(country) AS country_upper
FROM customers;
```

### Extracting text

```sql
SELECT SUBSTR(name, 1, 5)
FROM customers;

SELECT LEFT(name, 5)
FROM customers;

SELECT RIGHT(name, 3)
FROM customers;
```

Functions for text, dates, and numbers vary by database.

### Removing duplicate rows

```sql
SELECT DISTINCT *
FROM customers;
```

For a more general deduplication, identify the preferred row and use a window function.

## 6. CASE Expressions

`CASE` creates conditional categories and derived columns.

```sql
SELECT
    revenue,
    CASE
        WHEN revenue >= 1000 THEN 'High'
        WHEN revenue >= 500 THEN 'Medium'
        ELSE 'Low'
    END AS revenue_segment
FROM sales;
```

It is commonly used for:

- Binning numeric values
- Mapping codes to labels
- Creating flags
- Handling missing values
- Performing conditional aggregations

## 7. Aggregate Functions

Common aggregates:

```sql
COUNT(*)
COUNT(column)
SUM(column)
AVG(column)
MIN(column)
MAX(column)
```

Example:

```sql
SELECT
    COUNT(*) AS order_count,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_revenue,
    MIN(revenue) AS minimum_revenue,
    MAX(revenue) AS maximum_revenue
FROM sales;
```

### Conditional aggregation

```sql
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed_orders,
    AVG(CASE WHEN status = 'Returned' THEN revenue ELSE NULL END) AS returned_average
FROM sales;
```

SQLite supports `FILTER` in some contexts, but `CASE` is more portable.

## 8. GROUP BY and HAVING

```sql
SELECT
    city,
    COUNT(*) AS customer_count
FROM customers
GROUP BY city;
```

Rule: selected non-aggregated columns must appear in `GROUP BY`.

`WHERE` filters rows before grouping. `HAVING` filters groups after grouping.

```sql
SELECT
    city,
    AVG(revenue) AS average_revenue
FROM customers
JOIN sales USING (customer_id)
WHERE order_date >= '2025-01-01'
GROUP BY city
HAVING AVG(revenue) >= 100
ORDER BY average_revenue DESC;
```

## 9. Joins

Joins combine rows from tables based on related columns.

### Join types

| Join | Result |
| --- | --- |
| `INNER JOIN` | Rows matching in both tables |
| `LEFT JOIN` | Every left row, with matching right rows if available |
| `RIGHT JOIN` | Every right row, with matching left rows if available |
| `FULL OUTER JOIN` | Matching rows plus unmatched rows from both tables |
| `CROSS JOIN` | Every combination of rows |

### INNER JOIN

```sql
SELECT c.customer_id, c.name, s.order_id, s.revenue
FROM customers AS c
INNER JOIN sales AS s
    ON c.customer_id = s.customer_id;
```

### LEFT JOIN

```sql
SELECT c.customer_id,
       c.name,
       s.order_id
FROM customers AS c
LEFT JOIN sales AS s
    ON c.customer_id = s.customer_id;
```

Use `WHERE s.order_id IS NULL` to find customers with no matching sales:

```sql
SELECT c.*
FROM customers AS c
LEFT JOIN sales AS s
    ON c.customer_id = s.customer_id
WHERE s.order_id IS NULL;
```

### Join key checks

Before joining, check:

- Key uniqueness
- Missing keys
- Duplicate keys
- Data type compatibility
- Case and whitespace differences
- Unexpected unmatched rows
- Whether the join increases row counts

## 10. Set Operations

Set operations combine result sets.

| Operation | Behaviour |
| --- | --- |
| `UNION` | Combine and remove duplicates |
| `UNION ALL` | Combine without removing duplicates |
| `INTERSECT` | Return rows present in both results |
| `EXCEPT` / `MINUS` | Return rows in the first result but not the second |

```sql
SELECT customer_id FROM customers
UNION
SELECT customer_id FROM sales;

SELECT customer_id FROM customers
EXCEPT
SELECT customer_id FROM sales;
```

Column counts and compatible data types must match.

## 11. Subqueries

A subquery is a query inside another query.

### Scalar subquery

```sql
SELECT *
FROM sales
WHERE revenue > (
    SELECT AVG(revenue)
    FROM sales
);
```

### Subquery in FROM

```sql
SELECT city, AVG(revenue) AS average_revenue
FROM (
    SELECT c.city, s.revenue
    FROM customers AS c
    JOIN sales AS s
        ON c.customer_id = s.customer_id
) AS customer_sales
GROUP BY city;
```

Give derived tables an alias.

### EXISTS

```sql
SELECT c.*
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM sales AS s
    WHERE s.customer_id = c.customer_id
);
```

`EXISTS` checks for matching rows and avoids some duplicate concerns.

## 12. Common Table Expressions

A Common Table Expression (CTE) gives a query a named temporary result.

```sql
WITH completed_sales AS (
    SELECT *
    FROM sales
    WHERE status = 'Completed'
),
city_totals AS (
    SELECT
        c.city,
        SUM(s.revenue) AS total_revenue
    FROM completed_sales AS s
    JOIN customers AS c
        ON c.customer_id = s.customer_id
    GROUP BY c.city
)
SELECT *
FROM city_totals
ORDER BY total_revenue DESC;
```

CTEs improve readability. Recursive CTEs can traverse hierarchical or sequential data.

## 13. Window Functions

Window functions calculate values across related rows without collapsing the result into one row per group.

### Syntax

```sql
function(expression) OVER (
    PARTITION BY column
    ORDER BY column
    ROWS BETWEEN ...
)
```

### Ranking

```sql
SELECT
    customer_id,
    revenue,
    RANK() OVER (
        PARTITION BY city
        ORDER BY revenue DESC
    ) AS revenue_rank
FROM sales;
```

Common ranking functions:

- `ROW_NUMBER()`: unique sequential number
- `RANK()`: tied values receive the same rank, leaving gaps
- `DENSE_RANK()`: tied values receive the same rank without gaps
- `NTILE(n)`: divides rows into approximately equal buckets

### Running and partition totals

```sql
SELECT
    order_date,
    revenue,
    SUM(revenue) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_revenue
FROM sales;
```

### Lag and lead

```sql
SELECT
    order_date,
    revenue,
    LAG(revenue) OVER (
        ORDER BY order_date
    ) AS previous_revenue,
    LEAD(revenue) OVER (
        ORDER BY order_date
    ) AS next_revenue
FROM sales;
```

Useful for period comparisons, time gaps, and change calculations.

### Deduplicating with window functions

```sql
WITH ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY customer_id
               ORDER BY updated_at DESC
           ) AS rn
    FROM customers
)
SELECT *
FROM ranked
WHERE rn = 1;
```

## 14. Date and Time

Date syntax differs across systems.

```sql
-- SQLite
DATE(order_date)
STRFTIME('%Y-%m', order_date)

-- PostgreSQL
DATE_TRUNC('month', order_date)
order_date + INTERVAL '1 day'

-- MySQL
DATE(order_date)
DATE_FORMAT(order_date, '%Y-%m')
DATE_ADD(order_date, INTERVAL 1 DAY)

-- SQL Server
CAST(order_date AS DATE)
DATENAME(month, order_date)
DATEADD(day, 1, order_date)
```

Important practices:

- Store timestamps in a consistent timezone
- Use UTC for operational storage when appropriate
- Convert to local time for presentation
- Use explicit boundaries for date ranges
- Avoid filtering with functions on indexed date columns

Example half-open date range:

```sql
WHERE order_date >= '2025-01-01'
  AND order_date <  '2025-02-01';
```

## 15. Numeric and String Functions

### Numeric

```sql
ROUND(revenue, 2)
ABS(revenue)
```

`CEIL`/`CEILING`, `FLOOR`, and random functions vary by database.

### String

```sql
LENGTH(name)
TRIM(name)
LOWER(name)
UPPER(name)
CONCAT(first_name, ' ', last_name)
SUBSTR(name, 1, 3)
```

## 16. Creating and Modifying Tables

### CREATE TABLE

```sql
CREATE TABLE sales (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    revenue NUMERIC(12, 2) NOT NULL,
    status TEXT
);
```

### Constraints

- `PRIMARY KEY`
- `FOREIGN KEY`
- `NOT NULL`
- `UNIQUE`
- `CHECK`
- `DEFAULT`

Example:

```sql
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    revenue NUMERIC(12, 2) CHECK (revenue >= 0),
    status TEXT DEFAULT 'Pending',
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
```

### INSERT

```sql
INSERT INTO customers (customer_id, name, city)
VALUES (1, 'Ada', 'London');
```

### UPDATE

```sql
UPDATE customers
SET city = 'Manchester'
WHERE customer_id = 1;
```

Always test an `UPDATE` with `SELECT` first and include a safe `WHERE` clause.

### DELETE

```sql
DELETE FROM customers
WHERE customer_id = 1;
```

Use transactions for destructive changes.

### ALTER TABLE

```sql
ALTER TABLE customers
ADD COLUMN email TEXT;
```

## 17. Transactions

A transaction groups changes into an atomic unit.

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 100
WHERE account_id = 2;

COMMIT;
```

- `COMMIT`: save changes
- `ROLLBACK`: undo changes
- `SAVEPOINT`: create a point for partial rollback

Transactions are essential for reliable data updates.

## 18. Indexes and Query Performance

An index helps the database locate matching rows faster.

```sql
CREATE INDEX idx_sales_customer_id
ON sales (customer_id);

CREATE INDEX idx_sales_date_revenue
ON sales (order_date, revenue);
```

Important considerations:

- Indexes speed up reads but add write and storage costs
- Index primary and frequently joined or filtered columns
- Use composite indexes for common filter combinations
- Column order matters in a composite index
- Avoid functions on indexed columns in `WHERE`
- Use `EXPLAIN` or `EXPLAIN QUERY PLAN` to inspect execution
- Read only required columns and rows
- Filter before joining or aggregating when logically valid

SQL optimization depends on the database engine.

## 19. Data Quality and Validation

Useful checks:

```sql
-- Row count
SELECT COUNT(*) FROM customers;

-- Duplicate primary keys
SELECT customer_id, COUNT(*) AS row_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Missing values
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS missing_city
FROM customers;

-- Invalid values
SELECT *
FROM sales
WHERE revenue < 0;

-- Duplicate complete records
SELECT *
FROM customers
GROUP BY customer_id, name, city
HAVING COUNT(*) > 1;

-- Orphan foreign keys
SELECT s.*
FROM sales AS s
LEFT JOIN customers AS c
    ON c.customer_id = s.customer_id
WHERE c.customer_id IS NULL;
```

A reliable analysis validates:

- Row counts
- Primary-key uniqueness
- Foreign-key integrity
- Missing values
- Invalid or out-of-range values
- Unexpected categories
- Duplicate records
- Join multiplication
- Date ranges
- Reconciliation totals

## 20. Pivoting and Reshaping

A conditional aggregation can create a wide report:

```sql
SELECT
    city,
    SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN status = 'Returned' THEN 1 ELSE 0 END) AS returned,
    SUM(CASE WHEN status = 'Pending' THEN 1 ELSE 0 END) AS pending
FROM sales AS s
JOIN customers AS c
    ON c.customer_id = s.customer_id
GROUP BY city;
```

The database has native pivot and unpivot features in some systems, but syntax varies.

## 21. Sampling

Sampling helps test queries on large tables.

```sql
-- SQLite and PostgreSQL
SELECT *
FROM sales
LIMIT 1000;

-- Random sample in PostgreSQL
SELECT *
FROM sales
TABLESAMPLE SYSTEM (1);

-- Random sample in MySQL
SELECT *
FROM sales
ORDER BY RAND()
LIMIT 1000;
```

Random sampling is not guaranteed to be representative. Use stratified sampling when required.

## 22. Views

A view is a saved query that acts like a table.

```sql
CREATE VIEW completed_sales AS
SELECT *
FROM sales
WHERE status = 'Completed';

SELECT *
FROM completed_sales;
```

Views improve reuse and abstraction but do not always improve performance.

## 23. Temporary Tables

Temporary tables store intermediate results for a session or connection.

```sql
CREATE TEMP TABLE high_value_sales AS
SELECT *
FROM sales
WHERE revenue >= 1000;

SELECT *
FROM high_value_sales;
```

Use CTEs for short query pipelines and temporary tables for reusable intermediate datasets.

## 24. SQL in Data Science Workflow

Typical workflow:

1. Inspect tables and schemas.
2. Validate row counts and keys.
3. Filter relevant records.
4. Clean text and dates.
5. Join dimensions and facts.
6. Handle missing values.
7. Aggregate at the required grain.
8. Create features with `CASE` and window functions.
9. Remove duplicates and validate totals.
10. Export or load the final dataset for Python, R, or BI tools.

Example analysis-ready query:

```sql
WITH monthly_customer_sales AS (
    SELECT
        c.customer_id,
        c.city,
        STRFTIME('%Y-%m', s.order_date) AS month,
        COUNT(*) AS order_count,
        SUM(s.revenue) AS monthly_revenue
    FROM sales AS s
    JOIN customers AS c
        ON c.customer_id = s.customer_id
    WHERE s.status = 'Completed'
      AND s.order_date >= '2025-01-01'
    GROUP BY c.customer_id, c.city, STRFTIME('%Y-%m', s.order_date)
)
SELECT *
FROM monthly_customer_sales
ORDER BY month, customer_id;
```

## 25. Query Writing Checklist

Before trusting an analysis, verify:

- Tables and columns exist in the expected schema
- Join keys are unique and complete
- `WHERE` filters do not accidentally remove valid rows
- `JOIN` direction is correct
- `NULL` logic is intentional
- `GROUP BY` produces the intended grain
- Aggregates ignore or include `NULL` correctly
- Duplicate join rows are not inflating totals
- Date ranges include or exclude endpoints intentionally
- Aliases are clear
- Results are reconciled against known totals
- Query is formatted and readable

## 26. SQL vs Pandas

| SQL | Pandas |
| --- | --- |
| Filter rows | `.loc` or Boolean indexing |
| Select columns | `df[columns]` |
| `WHERE` | Boolean filtering |
| `GROUP BY` | `.groupby()` |
| `JOIN` | `.merge()` |
| `ORDER BY` | `.sort_values()` |
| `LIMIT` | `.head()` |
| `DISTINCT` | `.drop_duplicates()` |

Use SQL to retrieve and reduce large datasets near the source. Use Python and Pandas for advanced modeling, statistical analysis, and custom transformations.
