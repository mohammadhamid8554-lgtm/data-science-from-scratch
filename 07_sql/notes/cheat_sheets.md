# SQL Cheat Sheets

## Topic 1: Database fundamentals (Lessons 1.1–1.3)

### Big ideas

- Database = one organised, shared store of data. Relational = tables linked by keys.
- Store each fact once (city lives in customers, not in every order), or you get redundancy and update anomalies.
- MySQL = server → database → table → rows.

### Commands

```sql
SELECT VERSION();        -- MySQL version (mine: 8.0.40)
SHOW DATABASES;          -- list databases
CREATE DATABASE IF NOT EXISTS shopdb;  -- create it if needed
USE shopdb;              -- work inside it
SHOW TABLES;             -- list its tables
DESCRIBE customers;      -- schema: one row per column (≈ df.info())
```

### Core data types

| Type         | Use for                   |
|--------------|---------------------------|
| INT          | ids, counts               |
| VARCHAR(n)   | text up to n characters   |
| DECIMAL(p,s) | money (exact)             |
| DATE         | YYYY-MM-DD                |

### Watch out

- Never edit system databases: mysql, sys, information_schema, performance_schema.
- Every statement ends with `;`
- Money → DECIMAL, never FLOAT.
