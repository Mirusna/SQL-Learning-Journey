-- DAY 08: SUBQUERIES, GROUP BY, WINDOW FUNCTIONS,
-- ON DELETE AND STORED PROCEDURES


-- 1. SUBQUERIES
-- A subquery is a query written inside another SQL query.
-- It is used when we need the result of one query
-- to execute another query.

-- Find employees whose salary is greater than
-- the average salary.

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- Find employees who earn more than the average salary
-- and have an age greater than 25.

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
AND age > 25;


-- Find employees who report to a manager
-- whose manager_id is 2000.

SELECT *
FROM employees
WHERE manager_id = (
    SELECT manager_id
    FROM employees
    WHERE e_id = 2000
);


-- 2. GROUP BY
-- GROUP BY is used to group rows with the same values.
-- It is commonly used with aggregate functions.

-- Find the total salary for each manager.

SELECT manager_id, SUM(salary)
FROM employees
GROUP BY manager_id;


-- Find the average salary for each manager.

SELECT manager_id, AVG(salary)
FROM employees
GROUP BY manager_id;


-- 3. HAVING
-- HAVING is used to filter grouped records.
-- WHERE filters rows before grouping.
-- HAVING filters groups after grouping.

-- Find managers whose employees' total salary
-- is greater than 300000.

SELECT manager_id, SUM(salary) AS total_salary
FROM employees
GROUP BY manager_id
HAVING SUM(salary) > 300000;


-- 4. WINDOW FUNCTIONS
-- Window functions perform calculations across related rows.
-- They do not combine rows like GROUP BY.

-- ROW_NUMBER()
-- Assigns a unique sequential number to each row.

SELECT
    name,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;


-- RANK()
-- Assigns ranks to records.
-- Equal values receive the same rank.
-- The next rank is skipped.

SELECT
    name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS employee_rank
FROM employees;


-- DENSE_RANK()
-- Assigns ranks without skipping the next rank.

SELECT
    name,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS employee_rank
FROM employees;


-- PARTITION BY
-- Divides rows into groups and applies a window function
-- separately to each group.

SELECT
    name,
    manager_id,
    salary,
    ROW_NUMBER() OVER (
        PARTITION BY manager_id
        ORDER BY salary DESC
    ) AS row_num
FROM employees;


-- 5. ON DELETE CASCADE
-- When a parent record is deleted,
-- the corresponding child records are also deleted.

-- Example:

CREATE TABLE customers (
    c_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50)
);

CREATE TABLE transactions (
    t_id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(10,2),
    customer_id INT,
    FOREIGN KEY (customer_id)
        REFERENCES customers(c_id)
        ON DELETE CASCADE
);


-- 6. ON DELETE SET NULL
-- When a parent record is deleted,
-- the corresponding foreign key in the child table
-- is automatically set to NULL.

-- Example:

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(50),
    dept_id INT NULL,
    FOREIGN KEY (dept_id)
        REFERENCES departments(dept_id)
        ON DELETE SET NULL
);


-- 7. STORED PROCEDURES
-- A stored procedure is a group of SQL statements
-- saved in the database.
-- It can be executed whenever required.

-- Creating a stored procedure

DELIMITER //

CREATE PROCEDURE get_employees()
BEGIN
    SELECT *
    FROM employees;
END //

DELIMITER ;


-- Calling the stored procedure

CALL get_employees();


-- Dropping a stored procedure

DROP PROCEDURE get_employees;


-- END OF DAY 08:
-- SUBQUERIES, GROUP BY, WINDOW FUNCTIONS,
-- ON DELETE AND STORED PROCEDURES