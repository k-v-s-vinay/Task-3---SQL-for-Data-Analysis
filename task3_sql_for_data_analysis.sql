create database ecommerce_db;
use ecommerce_db;
-- CREATION OF TABLES--------------------------------------------------------------------------
-- Customer Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

-- Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order Items Table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

show tables;
-- INSERION OF VALUES --------------------------------------------------------------------
INSERT INTO customers (customer_id, customer_name, email, city) VALUES
(1, 'Vinay Kamsala', 'vinay@example.com', 'Anantapur'),
(2, 'Sai Vijay', 'sai@example.com', 'Mumbai'),
(3, 'Venkat Verma', 'venkat@example.com', 'Bangalore'),
(4, 'Priya Sharma', 'priya@example.com', 'Hyderabad');


INSERT INTO products (product_id, name, category, price) VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Smartphone', 'Electronics', 25000.00),
(103, 'Headphones', 'Accessories', 2000.00),
(104, 'Backpack', 'Travel', 1500.00);

INSERT INTO orders (order_id, customer_id, order_date, amount) VALUES
(201, 1, '2025-08-01', 57000.00),
(202, 2, '2025-08-02', 26500.00),
(203, 3, '2025-08-03', 2000.00),
(204, 1, '2025-08-04', 2500.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity) VALUES
(1, 201, 101, 1),  
(2, 201, 103, 1),  
(3, 202, 102, 1),  
(4, 203, 103, 1),  
(5, 204, 104, 1);  

-- DISPLAY TABLES----------------------------------------------------------------------------
select * from customers;
select * from products;
select * from orders;
select * from order_items;


-- A. Use SELECT, WHERE, ORDER BY, GROUP BY -------------------------------------------------
SELECT o.order_id, c.customer_name AS customer, o.order_date, o.amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- Get all the customers from Hyderabad
SELECT * FROM customers
WHERE city = 'Hyderabad';

-- Total sales amount per customer
SELECT customer_id, SUM(amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;

-- B.JOINS-----------------------------------------------------------------------------------
-- INNER JOIN: List all orders with customer details
SELECT o.order_id, c.customer_name, o.amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- LEFT JOIN: Show all customers, even if they didn’
SELECT c.customer_name, o.order_id, o.amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- RIGHT JOIN QUERY:
SELECT 
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.order_date,
    orders.amount
FROM 
    orders
RIGHT JOIN 
    customers
ON 
    orders.customer_id = customers.customer_id;

-- C.SUBQUERIES-----------------------------------------------------------------------------
-- subquery 1:- Get customers who placed more than one order
SELECT customer_id
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;

-- Using subquery 2:- Get customers who spent more than the average amount
SELECT customer_id, SUM(amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING total_spent > (
    SELECT AVG(amount) FROM orders
);

-- D.AGGREGATE FUNCTIONS-------------------------------------------------------------------
-- 1.Total revenue
SELECT SUM(amount) AS total_revenue FROM orders;

-- 2.Average order amount
SELECT AVG(amount) AS avg_order_value FROM orders;

-- 3.Max and Min order values
SELECT MAX(amount) AS max_order, MIN(amount) AS min_order FROM orders;

-- 4.Number of orders per city
SELECT c.city, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;

-- E.CREATE VIEWS------------------------------------------------------------------------------
-- Create a view of customer orders with names
CREATE VIEW customer_orders_summary AS
SELECT o.order_id, c.customer_name, o.order_date, o.amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- Query the view
SELECT * FROM customer_orders_summary
ORDER BY amount DESC;

-- F.OPTIMIZE QUERIES WITH INDEXES---------------------------------------------------------------
-- Create index on order_date for faster time-based filtering
CREATE INDEX idx1_order_date ON orders(order_date);

-- Create index on customer_id for faster joins
CREATE INDEX idx1_customer_id ON orders(customer_id);

