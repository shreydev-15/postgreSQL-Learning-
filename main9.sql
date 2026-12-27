-- SQL Window functions 

--Give me prodyct's price sum on the category level

SELECT * FROM categories;
SELECT * FROM products;

-- Give me total product's price on category level
-- Window function

SELECT
    category_id,
    product_name,
    product_price,
    SUM(product_price) over (PARTITION BY category_id) as category_total_price
FROM products;


--Without affecting or reducing the price give me the averga eprice of the products

--over() for table level aggregation

SELECT *, AVG(product_price) over () as avg_price
FROM products;

--Give rank to a product based on how pricy it is

SELECT 
    product_name,
    product_price,
    ROW_NUMBER() OVER (ORDER BY product_price DESC) as prod_row_num,
    RANK() OVER (ORDER BY product_price DESC) as prod_rank
FROM products;

--for giving the serial wise rank

SELECT 
    product_name,
    product_price,
    ROW_NUMBER() OVER (ORDER BY product_price DESC) as prod_row_num,
    RANK() OVER (ORDER BY product_price DESC) as prod_rank,
    DENSE_RANK() OVER (ORDER BY product_price DESC) as prod_dense_rank
FROM products;