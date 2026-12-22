--DQL (Data Query Language) commands are used to retrieve data from database structures, such as tables and views.

SELECT product_id, product_name AS 'Product Name', stock_quantity
FROM products --! to retrive only selected columns from the table
 
SELECT DISTINCT country FROM customers; --! to retrive only unique values from the table


SELECT * FROM products
WHERE product_price BETWEEN 500 AND 1000; --! to retrive only the records that fall within the specified range 500 and 1000 are inclusive

SELECT * FROM products
WHERE stock_quantity >0 AND product_price < 1500; --! to retrive only the records that meet both conditions

SELECT * FROM products
WHERE category_id IN (1, 3, 4) --! to retrive only the records that belong to the specified categories 1, 3, and 4



SELECT product_name FROM products
WHERE product_name LIKE 'S%'; --! to retrive only the records that start with the letter 'S'


INSERT INTO products (category_id, product_name, product_price, stock_quantity)
VALUES (2, 'Wireless keyboard', 1999.00, 40),
(3, 'Wireless Router', 2999.00, 25),
(4, 'Data Structures Book', 599.00, 30),
(5, 'Laptop Stand', 1499.00, 50);

SELECT * FROM products

--! give me product having product product name starting with "Wireless"

SELECT * FROM products
WHERE product_name LIKE 'Wireless%'; --! to retrive only the records that start with the word 'Wireless'

--! % means aage kuch bhi, strictly wireless means sirf wireless


SELECT * FROM customers
WHERE referred_by IS NULL; --! to retrive only the records where referral code is not provided

SELECT
    first_name,
    last_name,
    COALESCE(CAST(referred_by AS VARCHAR(255)), 'No referral') AS referred_by
FROM customers; --! to retrive only the records where phone number is not provided,


SELECT * FROM products
ORDER BY product_price DESC; --! to retrive only the records in descending order of product price

SELECT * FROM products
ORDER BY product_price ASC; --! to retrive only the records in ascending order of product price

SELECT * FROM products
ORDER BY category_id, product_price;

--Give me most 5 expensive products;

SELECT * FROM products
ORDER BY product_id DESC
LIMIT 5
OFFSET 5; ---! to skip the first 5 records and retrieve the next 5 records


--pagination in SQL is a technique used to divide a large set of results into smaller, more manageable chunks or pages. This is often done to improve performance and user experience when displaying data in applications or web interfaces.

FE: page: 1,2,3

p: 1: OFFSER: 0
p: 2: OFFSET: 10
p: 3: OFFSET: 20

offset = (page -1)*limit