-- Improved version of the subquery (CTE- common table expression)

-- WITH var_name AS (
--     ...sql query
-- )

WITH category_stats AS (
    SELECT 
  p.category_id,
  SUM(oi.quantity * oi.unit_price) as category_sales
FROM order_items as oi
LEFT JOIN products as p on p.product_id = oi.product_id
GROUP BY p.category_id
)

SELECT  
  c.category_name,
  category_stats.category_sales
FROM category_stats
LEFT JOIN categories as c on c.category_id = category_stats.category_id;

--Finding highest selling category hsc from cte

WITH category_stats AS (
    SELECT 
  p.category_id,
  SUM(oi.quantity * oi.unit_price) as category_sales
FROM order_items as oi
LEFT JOIN products as p on p.product_id = oi.product_id
GROUP BY p.category_id
), 
hsc AS (
    SELECT * FROM category_stats
    ORDER BY category_sales DESC
    LIMIT 1
)
SELECT c.category_name, hsc.category_sales FROM hsc
LEFT JOIN categories as c on c.category_id = hsc.category_id

--Resuability 
-- Give me total number of a customer 
-- Also give me average spend of all customers
-- Also give me flag TRUE or FALSE basis of if the customer ghave average spending 

WITH customer_total as (
SELECT 
    o.customer_id,
    SUM(oi.quantity * oi.unit_price) as customer_spend
FROM orders as o
LEFT JOIN order_items as oi on oi.order_id = o.order_id
WHERE o.status = 'delivered'
GROUP BY o.customer_id
)
SELECT 
  ct.customer_id,
  ct.customer_spend,
  ROUND((SELECT AVG(customer_spend) FROM customer_total), 2) as avg_spend,
  ct.customer_spend > (SELECT AVG(customer_spend) FROM customer_total) as is_above_avg
FROM customer_total as ct;

-- by using subquery only it would have been much mch longer 


