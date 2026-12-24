SELECT * FROM orders;
SELECT * FROM employees;

--! Give me the details of the employee who has the status of 'delivered'

-- Here we'll the concepts of join
SELECT o.status, o.order_id, e.email, e.first_name 
FROM orders AS o
INNER JOIN  employees AS e ON o.employee_id = e.employee_id --if the employee id was null if would directly skip the record and not show it in the result set

-- WHERE o.order_status = 'delivered'; if u want to filter further with some condition

SELECT o.status, o.order_id, e.email, e.first_name 
FROM orders AS o
LEFT JOIN  employees AS e ON o.employee_id = e.employee_id -- would still give the left order id if employee id was null includes all rows of left table

SELECT o.status, o.order_id, e.email, e.first_name 
FROM orders AS o
RIGHT JOIN  employees AS e ON o.employee_id = e.employee_id  --The same it would favour right side of the table 

--Full outer join in not strict for either of the tables (Dono ko khulla chhoot)
SELECT o.status, o.order_id, e.email, e.first_name 
FROM orders AS o
FULL OUTER JOIN  employees AS e ON o.employee_id = e.employee_id 

SELECT * FROM departments CROSS JOIN categories --Like a cartisian product where we are joining every row of one table to every row of another table 


SELECT c.first_name, c.email, o.status, o.order_id FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.status  = 'delivered';

-- Give me orders which have not been paid
SELECT * FROM orders as o
LEFT JOIN payments as p ON p.order_id = o.order_id
WHERE p.payment_id is NULL;

SELEct o.order_id, o.status, oi.product_id, oi.unit_price, p.product_name, p.product_price, c.category_name, cu.first_name, cu.last_name FROM orders AS o
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
LEFT JOIN products AS p ON p.product_id = oi.product_id
LEFT JOIN categories as c on c.category_id = p.category_id
LEFT JOIN customers as cu ON cu.customer_id = o.customer_id;

SELECT emp.employee_id, emp.first_name, emp.last_name, man_tb.first_name, man_tb.last_name FROM employees AS emp
LEFT JOIN employees AS man_tb ON emp.manager_id = man_tb.employee_id;