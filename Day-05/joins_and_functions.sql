
-- DAY 05: FOREIGN KEY, JOINS AND AGGREGATE FUNCTIONS

-- 1. FOREIGN KEY

-- Create Customers Table (Parent Table)

CREATE TABLE customers (
    c_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(20),
    age INT
);

-- Create Transactions Table (Child Table)

CREATE TABLE transactions (
    t_id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(6,2),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(c_id)
);

-- Insert values into Customers

INSERT INTO customers (name, age)
VALUES
('Siva', 25),
('Ram', 30),
('Seenu', 28);

-- Insert values into Transactions

INSERT INTO transactions (amount, customer_id)
VALUES
(200, 1),
(300, 1),
(400, 2);

-- Add Foreign Key to Existing Table

ALTER TABLE transactions
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES customers(c_id);

-- NOTE: Run the above ALTER TABLE command only
-- if the foreign key was not already created.


-- 2. JOINS

-- INNER JOIN
-- Returns only matching records from both tables.

SELECT *
FROM transactions
INNER JOIN customers
ON transactions.customer_id = customers.c_id;

-- Select Specific Columns using INNER JOIN

SELECT
    transactions.t_id,
    transactions.amount,
    customers.name
FROM transactions
INNER JOIN customers
ON transactions.customer_id = customers.c_id;


-- LEFT JOIN
-- Returns all records from the left table
-- and matching records from the right table.

SELECT *
FROM transactions
LEFT JOIN customers
ON transactions.customer_id = customers.c_id;


-- RIGHT JOIN
-- Returns all records from the right table
-- and matching records from the left table.

SELECT *
FROM transactions
RIGHT JOIN customers
ON transactions.customer_id = customers.c_id;


-- 3. AGGREGATE FUNCTIONS

-- Create Employees Table

CREATE TABLE employees (
    e_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL,
    age INT NOT NULL,
    salary INT
);

-- Insert values into Employees

INSERT INTO employees (name, age, salary)
VALUES
('Ram', 26, 10000),
('Reena', 30, 20000),
('Alice', 28, 25000);


-- COUNT()
-- Counts the number of records.

SELECT COUNT(name)
FROM employees;

-- Count employees whose age is greater than 25.

SELECT COUNT(name)
FROM employees
WHERE age > 25;


-- MAX()
-- Finds the maximum salary.

SELECT MAX(salary)
FROM employees;

-- Display employee with the highest salary.

SELECT *
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);


-- MIN()
-- Finds the minimum salary.

SELECT MIN(salary)
FROM employees;


-- SUM()
-- Calculates the total salary.

SELECT SUM(salary)
FROM employees;


-- AVG()
-- Calculates the average age.

SELECT AVG(age)
FROM employees;


-- 4. CONCAT() FUNCTION
-- Combines two or more strings.

SELECT CONCAT(name, e_id) AS username
FROM employees;


-- END OF DAY 05: FOREIGN KEY, JOINS AND FUNCTIONS
