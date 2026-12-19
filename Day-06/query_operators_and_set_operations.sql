-- DAY 06: LOGICAL OPERATORS, WILDCARDS, ORDER BY,
-- LIMIT, OFFSET AND UNION

-- 1. LOGICAL OPERATORS

-- AND
-- Both conditions should be satisfied.

SELECT *
FROM employees
WHERE age = 40 AND salary < 150000;


-- OR
-- Any one condition should be satisfied.

SELECT *
FROM employees
WHERE age > 30 OR salary > 150000;


-- NOT
-- Inverts the condition.

SELECT *
FROM employees
WHERE NOT age = 40;


-- 2. BETWEEN OPERATOR
-- Used to select values within a range.
-- Both starting and ending values are included.

SELECT *
FROM employees
WHERE age BETWEEN 24 AND 50;


-- 3. IN OPERATOR
-- Used to check multiple specified values.

SELECT *
FROM employees
WHERE age IN (23, 25);


-- 4. WILDCARD CHARACTERS
-- Used with the LIKE operator to search for patterns.

-- % represents zero or more characters.

-- Names starting with R

SELECT *
FROM employees
WHERE name LIKE 'R%';


-- Names ending with R

SELECT *
FROM employees
WHERE name LIKE '%R';


-- Names containing R

SELECT *
FROM employees
WHERE name LIKE '%R%';


-- _ represents exactly one character.

-- Names with any one character followed by 'eena'

SELECT *
FROM employees
WHERE name LIKE '_eena';


-- 5. ORDER BY
-- Used to sort records in ascending or descending order.

-- Ascending order

SELECT *
FROM employees
ORDER BY name ASC;


-- Descending order

SELECT *
FROM employees
ORDER BY salary DESC;


-- Sorting by joining date

SELECT *
FROM employees
ORDER BY join_date DESC;


-- 6. LIMIT
-- Used to restrict the number of records displayed.

-- Display only the first 3 records.

SELECT *
FROM employees
LIMIT 3;


-- Display the top 3 highest-paid employees.

SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 3;


-- 7. OFFSET
-- Used to skip a specified number of records.

-- Skip the first 2 records and display the next 3.

SELECT *
FROM employees
LIMIT 3 OFFSET 2;


-- 8. UNION
-- Combines the results of two SELECT statements.
-- Duplicate records are removed.

-- Example: Employees and expenses tables.

SELECT name, salary AS amount
FROM employees

UNION

SELECT name, amount
FROM expenses;


-- 9. UNION ALL
-- Combines the results of two SELECT statements.
-- Duplicate records are also displayed.

SELECT name, salary AS amount
FROM employees

UNION ALL

SELECT name, amount
FROM expenses;


-- END OF DAY 06:
-- LOGICAL OPERATORS, WILDCARDS, ORDER BY,
-- LIMIT, OFFSET AND UNION