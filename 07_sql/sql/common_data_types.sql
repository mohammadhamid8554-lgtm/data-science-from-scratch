-- +------------+------------------------------+---------------------+
-- | Type       | What it stores               | Example             |
-- +------------+------------------------------+---------------------+
-- | INT        | Whole numbers                 | 17                  |
-- | DECIMAL    | Exact decimal numbers         | 19.99               |
-- | VARCHAR(n) | Text up to a chosen length    | 'Ravi'              |
-- | DATE       | A calendar date               | '2026-12-03'        |
-- | DATETIME   | Date and time                 | '2026-12-03 14:30:00' |
-- +------------+------------------------------+---------------------+

CREATE TABLE students(
    student_id  INT,
    name        VARCHAR(100) NOT NULL,
    age         INT NOT NULL,
    fees        DECIMAL(9,2) NOT NULL,
    enrollment_data    DATE NOT NULL
);