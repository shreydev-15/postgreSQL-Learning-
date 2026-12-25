-- Give me total number of products in eavh category

SELECT * FROM products;

SELECT 
  category_id, COUNT(*)
FROM products
GROUP BY category_id;

SELECT 
  category_id,is_active, COUNT(*)
FROM products
GROUP BY category_id, is_active;

SELECT p.category_id, c.category_name, COUNT(*) FROM products as p
LEFT JOIN categories as c on c.category_id = p.category_id
GROUP BY p.category_id, c.category_name;

--To make the condition on aggregate query we use Having instead WHERE as WHERE checks each and every row of original table 

SELECT 
  category_id, COUNT(*)
FROM products
GROUP BY category_id
HAVING COUNT(*) > 2;

SELECT department_id, COUNT(*), SUM(salary) as total_dep_salary FROM employees
GROUP BY department_id
HAVING COUNT(*) > 1 AND SUM(salary) > 50000;


SELECT department_id, COUNT(*), SUM(salary) as total_dep_salary FROM employees
WHERE manager_id is NOT NULL
GROUP BY department_id
HAVING COUNT(*) > 1 AND SUM(salary) > 50000;