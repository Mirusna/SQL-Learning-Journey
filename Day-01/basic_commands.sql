


-- 1. CREATE DATABASE
CREATE DATABASE stores;


-- 2. USE DATABASE
USE stores;


-- 3. CREATE TABLE
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    salary DECIMAL(8,2),
    join_date DATE
);


-- 4. DISPLAY TABLE DATA
SELECT * FROM employees;


-- 5. RENAME TABLE
RENAME TABLE employees TO workers;


-- 6. ADD A NEW COLUMN
ALTER TABLE workers
ADD phone_numbers VARCHAR(10);


-- 7. RENAME COLUMN
ALTER TABLE workers
RENAME COLUMN phone_numbers TO ph_number;


-- 8. MODIFY COLUMN DATATYPE
ALTER TABLE workers
MODIFY COLUMN ph_number VARCHAR(100);


-- 9. MODIFY COLUMN POSITION
ALTER TABLE workers
MODIFY COLUMN ph_number VARCHAR(20)
AFTER emp_name;


-- 10. DROP TABLE
-- DROP TABLE workers;


-- 11. DROP DATABASE
-- DROP DATABASE stores;