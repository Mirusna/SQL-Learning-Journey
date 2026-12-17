
-- DAY 04: PRIMARY KEY, AUTO INCREMENT AND FOREIGN KEY

-- 1. PRIMARY KEY

CREATE TABLE transactions (
    t_id INT PRIMARY KEY,
    amount DECIMAL(6,2)
);

-- Insert values
INSERT INTO transactions
VALUES (1, 4000.65);

-- 2. AUTO INCREMENT

CREATE TABLE transactions_auto (
    t_id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(6,2)
);

-- Insert values
INSERT INTO transactions_auto (amount)
VALUES (4000.65);

INSERT INTO transactions_auto (amount)
VALUES (4500.50);

-- Set starting AUTO_INCREMENT value
ALTER TABLE transactions_auto
AUTO_INCREMENT = 200;

-- 3. FOREIGN KEY

-- Create parent table
CREATE TABLE customers (
    c_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT
);

-- Create child table
CREATE TABLE customer_transactions (
    t_id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(6,2),
    c_id INT,
    FOREIGN KEY (c_id) REFERENCES customers(c_id)
);

-- Insert customer details
INSERT INTO customers (name, age)
VALUES ('Priya', 22);

-- Insert transaction details
INSERT INTO customer_transactions (amount, c_id)
VALUES (4000.65, 1);

-- End of Day 04: Primary Key, Auto Increment and Foreign Key
