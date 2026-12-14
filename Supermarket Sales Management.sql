-- Supermarket Sales Management

-- DDL Commands

CREATE DATABASE IF NOT EXISTS supermarket_case;
use supermarket_case;

DROP TABLE IF EXISTS sale_items;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    category_id INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
	FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    sale_date DATE NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE sale_items (
    sale_item_id INT PRIMARY KEY,
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
	FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ALTER
ALTER TABLE customers ADD COLUMN email VARCHAR(100);


-- DML Commands
INSERT INTO categories VALUES
(1,'Grocery'),(2,'Dairy'),(3,'Personal Care'),(4,'Beverages');

INSERT INTO products VALUES
(101,'Rice 5kg',1,420.00,40),
(102,'Wheat Flour 5kg',1,260.00,35),
(103,'Milk 1L',2,60.00,80),
(104,'Cheese 200g',2,125.00,25),
(105,'Shampoo 340ml',3,210.00,30),
(106,'Soap Pack',3,95.00,50),
(107,'Orange Juice 1L',4,110.00,45),
(108,'Green Tea',4,180.00,20);

INSERT INTO customers (customer_id,customer_name,city,email) VALUES
(1,'Aarav Patil','Pune','aarav@example.com'),
(2,'Meera Shah','Mumbai','meera@example.com'),
(3,'Rohan Joshi','Pune','rohan@example.com'),
(4,'Sara Khan','Nashik','sara@example.com'),
(5,'Ishita Desai','Mumbai','ishita@example.com');

INSERT INTO sales VALUES
(1001,1,'2026-01-05','UPI'),
(1002,2,'2026-01-06','Card'),
(1003,1,'2026-01-08','Cash'),
(1004,3,'2026-01-10','UPI'),
(1005,4,'2026-01-12','Card'),
(1006,5,'2026-01-15','UPI');

INSERT INTO sale_items VALUES
(1,1001,101,1,420.00),(2,1001,103,2,60.00),
(3,1002,105,1,210.00),(4,1002,106,2,95.00),
(5,1003,102,2,260.00),(6,1003,107,1,110.00),
(7,1004,103,3,60.00),(8,1004,104,1,125.00),
(9,1005,108,2,180.00),(10,1005,106,1,95.00),
(11,1006,101,1,420.00),(12,1006,105,1,210.00);

-- UPDATE : correct the stock quantity for product 101.
UPDATE products SET stock_quantity = 38 WHERE product_id = 101;

-- DELETE : remove a test customer only if no sale references them.
INSERT INTO customers (customer_id,customer_name,city,email)
VALUES (99,'Test Customer','Pune','test@example.com');
DELETE FROM customers WHERE customer_id = 99;

-- 10 SQL 
-- 1. Display all products with their category names.
SELECT p.product_id, p.product_name, c.category_name, p.unit_price
FROM products p
JOIN categories c ON p.category_id = c.category_id
ORDER BY p.product_id;

-- 2. Find products priced above ₹150.
SELECT product_name, unit_price
FROM products
WHERE unit_price > 150
ORDER BY unit_price DESC;

-- 3. Display products with stock quantity below 30.
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 30;

-- 4. Calculate total quantity sold for each product.
SELECT p.product_name, SUM(si.quantity) AS total_quantity_sold
FROM products p
JOIN sale_items si ON p.product_id = si.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC;

-- 5. Calculate total revenue for each product.
SELECT p.product_name, SUM(si.quantity * si.unit_price) AS revenue
FROM products p
JOIN sale_items si ON p.product_id = si.product_id
GROUP BY  p.product_name
ORDER BY revenue DESC;

-- 6. Find customers who have placed more than one sale.
SELECT c.customer_name, COUNT(s.sale_id) AS number_of_sales
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY  c.customer_name
HAVING number_of_sales > 1;

-- 7. Find products whose unit price is greater than the average price of all products.
SELECT product_name, unit_price
FROM products
WHERE unit_price > (
    SELECT AVG(unit_price)
    FROM products );

-- 8. Find customers who have placed at least one sale.
SELECT customer_id, customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM sales
);


-- 9. Display sales made using UPI.
SELECT sale_id, sale_date, payment_method
FROM sales
WHERE payment_method = 'UPI'
ORDER BY sale_date;

-- 10. Find products whose selling price is higher than the average selling price of items in the Grocery category.
SELECT product_name, unit_price
FROM products
WHERE unit_price > (
    SELECT AVG(p.unit_price)
    FROM products p
    JOIN categories c
    ON p.category_id = c.category_id
    WHERE c.category_name = 'Grocery'
);



