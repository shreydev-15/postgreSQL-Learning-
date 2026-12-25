-- SQL subqueries

-- Writing a plain sql first 
SELECT* FROM customers;
SELECT * FROM orders;

SELECT * FROM customers as c 
LEFT JOIN orders as o on o.customer_id = c.customer_id
WHERE o.status = 'delivered';

--using sub query
SELECT * FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders WHERE status = 'delivered'
);

-- Give me the products which are having price > average price across all products 
--(p1,p2,p3,p4,p5) = 100,200,1000, 200,900 avergae being 375

SELECT * FROM products
WHERE product_price > (
    SELECT AVG(product_price)
    FROM products
);

SELECT 
  p.category_id,
  SUM(oi.quantity * oi.unit_price) as category_sales
FROM order_items as oi
LEFT JOIN products as p on p.product_id = oi.product_id
GROUP BY p.category_id;

--where categories having sales > 3000
--(Derivied Table example)

SELECT 
 *
FROM (SELECT 
  p.category_id,
  SUM(oi.quantity * oi.unit_price) as category_sales
FROM order_items as oi
LEFT JOIN products as p on p.product_id = oi.product_id
GROUP BY p.category_id
)
WHERE category_sales > 3000; 

-- if i want the name as well i have to join the categories table as well in this 

SELECT 
  c.category_name,
  category_stats.category_sales
FROM (SELECT 
  p.category_id,
  SUM(oi.quantity * oi.unit_price) as category_sales
FROM order_items as oi
LEFT JOIN products as p on p.product_id = oi.product_id
GROUP BY p.category_id
) as category_stats
LEFT JOIN categories as c on c.category_id = category_stats.category_id
WHERE category_sales > 3000; 