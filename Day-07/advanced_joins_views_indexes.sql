-- DAY 07: FULL OUTER JOIN, SELF JOIN, VIEWS AND INDEXES


-- 1. FULL OUTER JOIN
-- Returns all matching records from both tables.
-- It also returns unmatched records from both tables.
--
-- MySQL does not directly support FULL OUTER JOIN.
-- We can achieve the same result using LEFT JOIN, RIGHT JOIN and UNION.

-- LEFT JOIN + RIGHT JOIN

SELECT *
FROM employees e
LEFT JOIN managers m
ON e.manager_id = m.manager_id

UNION

SELECT *
FROM employees e
RIGHT JOIN managers m
ON e.manager_id = m.manager_id;


-- 2. SELF JOIN
-- A self join means joining a table with itself.
-- It is useful when records in the same table are related.
-- Example: Employees and their managers.

SELECT
    a.name AS employee_name,
    b.name AS manager_name
FROM employees a
INNER JOIN employees b
ON a.manager_id = b.e_id;


-- 3. VIEWS
-- A view is a virtual table based on the result of a SELECT query.
-- It can be used to display selected columns from a table.

-- Creating a view

CREATE VIEW employee_salary AS
SELECT name, salary
FROM employees;


-- Displaying data from the view

SELECT *
FROM employee_salary;


-- Creating another view with a join

CREATE VIEW reports_to AS
SELECT
    a.name AS employee_name,
    a.salary,
    b.name AS manager_name
FROM employees a
INNER JOIN employees b
ON a.manager_id = b.e_id;


-- Displaying the second view

SELECT *
FROM reports_to;


-- Dropping a view

DROP VIEW employee_salary;


-- 4. INDEXES
-- An index helps retrieve records faster.
-- It improves the speed of data retrieval.

-- Displaying indexes from a table

SHOW INDEX FROM employees;


-- Creating an index

CREATE INDEX name_idx
ON employees(name);


-- Creating an index on another column

CREATE INDEX salary_idx
ON employees(salary);


-- Displaying indexes again

SHOW INDEX FROM employees;


-- 5. DROPPING AN INDEX
-- Used to remove an existing index.

DROP INDEX name_idx
ON employees;


-- Removing another index

DROP INDEX salary_idx
ON employees;


-- END OF DAY 07:
-- FULL OUTER JOIN, SELF JOIN, VIEWS AND INDEXES