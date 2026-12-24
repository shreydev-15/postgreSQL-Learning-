-- SQL aggregate functions
-- Means combining multiple entries into one (average ctc of students)

SELECT * FROM customers;


--! in count(*) means all rows. It counts every row, including row containing NULL values

SELECT COUNT(*) FROM customers;
SELECT DISTINCT country FROM customers;
SELECT COUNT(DISTINCT country) FROM customers; 


SELECT  
    order_item_id,
    quantity,
    unit_price,
    quantity * unit_price as total_selling_price
FROM order_items;

SELECT SUM( quantity * unit_price) as total_rev FROM order_items;

SELECT 
  ROUND(AVG(product_price), 2) as avg_price 
FROM products;

--Maximum and minimum finder 

SELECT MIN(product_price) as min_price FROM products;
SELECT MAX(product_price) as max_price FROM products;

SELECT product_price FROM products ORDER BY product_price ASC LIMIT 1;
SELECT product_price FROM products ORDER BY product_price DESC LIMIT 1;