-- Day 06: Advanced SQL Queries, Stored Procedures and Triggers

-- 1. DENSE_RANK()
-- DENSE_RANK() assigns ranks to rows based on the specified order.
-- If two rows have the same value, they receive the same rank.
-- Unlike RANK(), DENSE_RANK() does not skip the next rank.

SELECT
    name,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;


-- 2. PARTITION BY
-- PARTITION BY divides rows into groups based on a column.
-- The ranking starts again within each group.

SELECT
    name,
    manager_id,
    join_date,
    ROW_NUMBER() OVER (
        PARTITION BY manager_id
        ORDER BY join_date
    ) AS row_num
FROM employees;


-- 3. ON DELETE
-- ON DELETE defines what happens to child records
-- when a referenced parent record is deleted.

-- ON DELETE SET NULL:
-- Sets the foreign key value to NULL.

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    employee_id INT,
    FOREIGN KEY (employee_id)
    REFERENCES employees(id)
    ON DELETE SET NULL
);


-- ON DELETE CASCADE:
-- Automatically deletes related child records
-- when the parent record is deleted.

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    employee_id INT,
    FOREIGN KEY (employee_id)
    REFERENCES employees(id)
    ON DELETE CASCADE
);


-- 4. STORED PROCEDURES
-- A stored procedure is a group of SQL statements
-- saved in the database and executed whenever required.
-- It is useful for running repeated queries.

-- Basic Stored Procedure

DELIMITER //

CREATE PROCEDURE get_employees()
BEGIN
    SELECT * FROM employees;
END //

DELIMITER ;

-- Calling the stored procedure
CALL get_employees();


-- 5. STORED PROCEDURE WITH INPUT PARAMETER
-- IN parameter is used to pass a value into a procedure.

DELIMITER //

CREATE PROCEDURE get_employee_by_id(IN e_id INT)
BEGIN
    SELECT *
    FROM employees
    WHERE id = e_id;
END //

DELIMITER ;

-- Calling the procedure with an input value
CALL get_employee_by_id(3);


-- 6. STORED PROCEDURE WITH OUTPUT PARAMETER
-- OUT parameter is used to return a value from a procedure.

DELIMITER //

CREATE PROCEDURE count_employees(OUT e_count INT)
BEGIN
    SELECT COUNT(name)
    INTO e_count
    FROM employees;
END //

DELIMITER ;

-- Calling the procedure
CALL count_employees(@e_count);

-- Displaying the returned value
SELECT @e_count;


-- 7. SELF JOIN
-- A self join is used to join a table with itself.
-- Example: Finding employees and their managers.

SELECT
    e.name AS employee,
    m.name AS manager
FROM employees e
JOIN employees m
ON e.manager_id = m.id;


-- 8. TRIGGERS
-- A trigger is a database object that automatically executes
-- when an INSERT, UPDATE or DELETE operation occurs.

-- Types of triggers:
-- BEFORE INSERT
-- AFTER INSERT
-- BEFORE UPDATE
-- AFTER UPDATE
-- BEFORE DELETE
-- AFTER DELETE


-- Example: BEFORE INSERT Trigger
-- If the new salary is NULL, assign a default salary of 40000.

DELIMITER $$

CREATE TRIGGER before_insert_employee
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    SET NEW.salary = IFNULL(NEW.salary, 40000);
END $$

DELIMITER ;


-- End of Day 06: Advanced SQL, Stored Procedures and Triggers