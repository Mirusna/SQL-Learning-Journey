-- =====================================
-- SQL LEARNING JOURNEY
-- DAY 2: INSERT, SELECT AND WHERE
-- =====================================

USE stores;


-- 1. INSERT SINGLE RECORD

INSERT INTO workers
VALUES (1, 'Mmm', 30000.50, '2021-03-15', '1234567890');


-- 2. INSERT MULTIPLE RECORDS

INSERT INTO workers
VALUES
(2, 'Ram', 40000.60, '2021-09-15', '1234567891'),
(3, 'Logic', 10000.50, NULL, NULL);


-- 3. INSERT INTO SPECIFIC COLUMNS

INSERT INTO workers (emp_id, emp_name, salary)
VALUES (4, 'John', 25000.50);


-- 4. SELECT ALL COLUMNS

SELECT * FROM workers;


-- 5. SELECT SPECIFIC COLUMNS

SELECT emp_name, salary
FROM workers;


-- 6. USING ALIAS

SELECT emp_name AS name, salary
FROM workers;


-- 7. WHERE CONDITION (=)

SELECT *
FROM workers
WHERE emp_id = 2;


-- 8. WHERE CONDITION (!=)

SELECT *
FROM workers
WHERE emp_id != 2;


-- 9. GREATER THAN CONDITION

SELECT *
FROM workers
WHERE salary > 10000;


-- 10. IS NULL

SELECT *
FROM workers
WHERE join_date IS NULL;


-- 11. IS NOT NULL

SELECT *
FROM workers
WHERE join_date IS NOT NULL;


-- 12. DATE CONDITION

SELECT *
FROM workers
WHERE join_date = '2021-03-15';

-- End of Day 02: INSERT, SELECT and WHERE