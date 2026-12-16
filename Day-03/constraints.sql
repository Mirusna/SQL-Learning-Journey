-- =====================================
-- DAY 3: ADDITIONAL SQL CONSTRAINTS
-- =====================================

USE stores;


-- 9. REMOVING AN EXISTING CHECK CONSTRAINT

ALTER TABLE products
DROP CHECK check_price;


-- 10. ADDING CHECK CONSTRAINT AGAIN

ALTER TABLE products
ADD CONSTRAINT check_price
CHECK (price < 100);


-- 11. DEFAULT CONSTRAINT

CREATE TABLE products_default (
    p_id INT,
    p_name VARCHAR(20),
    price DECIMAL(6,2) DEFAULT 10
);


-- 12. INSERTING WITHOUT PROVIDING PRICE

INSERT INTO products_default (p_id, p_name)
VALUES (1, 'Rice');


-- 13. DISPLAY DEFAULT VALUE

SELECT * FROM products_default;


-- 14. ADDING DEFAULT TO AN EXISTING TABLE

ALTER TABLE products_default
ALTER COLUMN price SET DEFAULT 20;


-- 15. TESTING THE UPDATED DEFAULT VALUE

INSERT INTO products_default (p_id, p_name)
VALUES (2, 'Dal');


SELECT * FROM products_default;