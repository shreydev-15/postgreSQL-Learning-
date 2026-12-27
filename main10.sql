-- Union and union all

--Union all basically concatinate the whole table with dublicate entries as well

--Union on the other hand do not make dublicate entries it strictly concatinates the unique entries

SELECT first_name, last_name, 'employee' as role
FROM employees
UNION SELECT first_name, last_name, 'customer' as role FROM customers;

--Indexes on high level
CREATE INDEX idx_customer_email on customers(email);

--(Customer table ke email column pe indexing)