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
