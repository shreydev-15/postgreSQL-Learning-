--! DML (Data Manipulation Language) commands are used to manipulate data within database structures, such as inserting, updating, deleting, and querying data.

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);



CREATE TABLE products(
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(100) NOT NULL,
    product_price NUMERIC(10, 2) NOT NULL CHECK (product_price > 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE customers (
    
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE,
    country VARCHAR(50) NOT NULL DEFAULT 'USA',
    loyalty_points INT NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    referred_by INT REFERENCES customers(customer_id)

);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'delivered', 'cancelled')),
    shipping_city VARCHAR(50) NOT NULL,
    notes TEXT

);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0)
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    amount NUMERIC(10, 2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(20) NOT NULL CHECK (payment_method IN ('credit_card', 'paypal', 'bank_transfer', 'cash')),
    payment_status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (payment_status IN ('pending', 'completed', 'failed'))
);


INSERT INTO categories (category_name, description)
VALUES
('Electronics', 'Electronic gadgets and devices'),
('Clothing', 'Men and women clothing'),
('Furniture', 'Home and office furniture'),
('Books', 'Educational and entertainment books'),
('Accessories', 'Mobile and computer accessories');

INSERT INTO products
(category_id, product_name, product_price, stock_quantity)
VALUES
(1, 'Laptop', 65000.00, 15),
(1, 'Smartphone', 25000.00, 30),
(1, 'Smart TV', 45000.00, 10),
(2, 'T-Shirt', 599.00, 100),
(2, 'Jeans', 1299.00, 50),
(3, 'Office Chair', 4500.00, 20),
(3, 'Study Table', 7000.00, 12),
(4, 'SQL Beginner Guide', 499.00, 40),
(4, 'Java Programming', 799.00, 25),
(5, 'Wireless Mouse', 799.00, 60);

INSERT INTO customers
(first_name, last_name, email, phone, address, country, loyalty_points, referred_by)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', 'Delhi', 'India', 100, NULL),
('Aman', 'Verma', 'aman@gmail.com', '9876543211', 'Noida', 'India', 150, 1),
('Priya', 'Singh', 'priya@gmail.com', '9876543212', 'Lucknow', 'India', 200, 1),
('Neha', 'Gupta', 'neha@gmail.com', '9876543213', 'Jaipur', 'India', 50, 2),
('Karan', 'Malhotra', 'karan@gmail.com', '9876543214', 'Mumbai', 'India', 300, NULL),
('Riya', 'Mehta', 'riya@gmail.com', '9876543215', 'Pune', 'India', 80, 3),
('Arjun', 'Yadav', 'arjun@gmail.com', '9876543216', 'Ghaziabad', 'India', 120, 2),
('Sneha', 'Kapoor', 'sneha@gmail.com', '9876543217', 'Dehradun', 'India', 90, NULL);

INSERT INTO orders
(customer_id, employee_id, order_date, status, shipping_city, notes)
VALUES
(1, 1, '2026-12-01', 'delivered', 'Delhi', 'Handle with care'),
(2, 2, '2026-12-02', 'processing', 'Noida', 'Express delivery'),
(3, 1, '2026-12-03', 'pending', 'Lucknow', 'Call before delivery'),
(4, 3, '2026-12-04', 'delivered', 'Jaipur', NULL),
(5, 2, '2026-12-05', 'cancelled', 'Mumbai', 'Customer cancelled'),
(1, 3, '2026-12-06', 'delivered', 'Delhi', NULL),
(6, 1, '2026-12-07', 'processing', 'Pune', 'Gift packaging'),
(7, 2, '2026-12-08', 'pending', 'Ghaziabad', NULL),
(8, 3, '2026-12-09', 'delivered', 'Dehradun', 'Priority delivery');


INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 65000.00),
(1, 10, 2, 799.00),
(2, 2, 1, 25000.00),
(2, 4, 3, 599.00),
(3, 8, 2, 499.00),
(3, 9, 1, 799.00),
(4, 6, 1, 4500.00),
(4, 7, 1, 7000.00),
(5, 3, 1, 45000.00),
(6, 5, 2, 1299.00),
(6, 10, 1, 799.00),
(7, 1, 1, 65000.00),
(7, 8, 3, 499.00),
(8, 4, 2, 599.00),
(9, 2, 1, 25000.00),
(9, 6, 1, 4500.00);

INSERT INTO payments
(order_id, payment_date, amount, payment_method, payment_status)
VALUES
(1, '2026-12-01', 66598.00, 'credit_card', 'completed'),
(2, '2026-12-02', 26797.00, 'paypal', 'completed'),
(3, '2026-12-03', 1797.00, 'cash', 'pending'),
(4, '2026-12-04', 11500.00, 'bank_transfer', 'completed'),
(5, '2026-12-05', 45000.00, 'credit_card', 'failed'),
(6, '2026-12-06', 3397.00, 'cash', 'completed'),
(7, '2026-12-07', 66497.00, 'credit_card', 'pending'),
(8, '2026-12-08', 1198.00, 'paypal', 'pending'),
(9, '2026-12-09', 29500.00, 'bank_transfer', 'completed');


SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;

SELECT 'employees' AS table_name, COUNT(*) AS row_count FROM employees
UNION ALL SELECT 'categories', COUNT(*) FROM categories
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments;


UPDATE products
SET product_price = 599
WHERE product_id = 8;

UPDATE products
SET is_active = FALSE;

SELECT * FROM products
ORDER BY product_id ASC;  --For changing the order, ASC for ascending and DSC for descending 


DELETE FROM departments  --this alone will delete all the records in the table but the table will still exist
WHERE department_id = 3;

SELECT * FROM orders;

SELECT * FROM order_items
WHERE order_id = 5;

DELETE FROM orders
WHERE order_id = 5;



