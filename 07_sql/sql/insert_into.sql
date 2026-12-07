USE shopdb;

-- INSERT INTO examples for the Customers table.

-- 1. Insert a row by specifying each column.
INSERT INTO Customers (
    CustomerName,
    ContactName,
    Address,
    City,
    PostalCode,
    Country
)
VALUES (
    'Cardinal',
    'Tom B. Erichsen',
    'Skagen 21',
    'Stavanger',
    '4006',
    'Norway'
);

-- 2. Insert a row into selected columns.
-- CustomerID is generated automatically; other omitted columns use their defaults.
INSERT INTO Customers (CustomerName, City, Country)
VALUES ('Cardinal', 'Stavanger', 'Norway');

-- 3. Insert multiple rows in a single statement.
INSERT INTO Customers (
    CustomerName,
    ContactName,
    Address,
    City,
    PostalCode,
    Country
)
VALUES
    ('Cardinal', 'Tom B. Erichsen', 'Skagen 21', 'Stavanger', '4006', 'Norway'),
    ('Greasy Burger', 'Per Olsen', 'Gateveien 15', 'Sandnes', '4306', 'Norway'),
    ('Tasty Tee', 'Finn Egan', 'Streetroad 19B', 'Liverpool', 'L1 0AA', 'UK');

-- Review the customer records.
SELECT *
FROM Customers;