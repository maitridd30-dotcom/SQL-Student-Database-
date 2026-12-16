
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

-- Products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert customers
INSERT INTO customers VALUES
(1, 'Aarav', 'Mumbai'),
(2, 'Riya', 'Thane'),
(3, 'Meera', 'Mumbai'),
(4, 'Kabir', 'Navi Mumbai'),
(5, 'Anaya', 'Thane');

-- Insert products
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Headphones', 'Electronics', 2000),
(103, 'Notebook', 'Stationery', 100),
(104, 'Backpack', 'Accessories', 1200),
(105, 'Mouse', 'Electronics', 800);

-- Insert orders
INSERT INTO orders VALUES
(1, 1, 101, 1, '2026-12-01'),
(2, 2, 102, 2, '2026-12-02'),
(3, 3, 103, 5, '2026-12-03'),
(4, 1, 104, 1, '2026-12-04'),
(5, 4, 105, 2, '2026-12-05'),
(6, 5, 102, 1, '2026-12-06'),
(7, 2, 101, 1, '2026-12-07');

-- 1. Display all orders
SELECT * FROM orders;

-- 2. Calculate total revenue
SELECT SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- 3. Find top-selling products by quantity
SELECT p.product_name,
       SUM(o.quantity) AS units_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;

-- 4. Find customer-wise spending
SELECT c.customer_name,
       SUM(o.quantity * p.price) AS total_spending
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

-- 5. Category-wise revenue
SELECT p.category,
       SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category;

-- 6. Find customers from Mumbai
SELECT * FROM customers
WHERE city = 'Mumbai';

-- 7. Count orders placed by each customer
SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
