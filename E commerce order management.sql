-- E-commerce Order Management

CREATE DATABASE  ecommerce_case;
USE ecommerce_case;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    available_stock INT NOT NULL DEFAULT 0
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ALTER: add a phone number field.
ALTER TABLE customers ADD COLUMN phone VARCHAR(15);

-- DML Commands

INSERT INTO customers (customer_id,customer_name,email,city,phone) VALUES
(1,'Anaya Kulkarni','anaya@example.com','Pune','9876500001'),
(2,'Vivaan Mehta','vivaan@example.com','Mumbai','9876500002'),
(3,'Diya Nair','diya@example.com','Bengaluru','9876500003'),
(4,'Kabir Singh','kabir@example.com','Pune','9876500004'),
(5,'Myra Rao','myra@example.com','Hyderabad','9876500005');

INSERT INTO products VALUES
(201,'Wireless Mouse','Electronics',599.00,50),
(202,'Keyboard','Electronics',899.00,35),
(203,'Water Bottle','Home',299.00,60),
(204,'Desk Lamp','Home',749.00,20),
(205,'Notebook Set','Stationery',199.00,100),
(206,'Backpack','Accessories',1299.00,15),
(207,'USB Drive 64GB','Electronics',499.00,40);

INSERT INTO orders VALUES
(5001,1,'2026-02-01','Delivered','UPI'),
(5002,2,'2026-02-02','Delivered','Card'),
(5003,1,'2026-02-05','Shipped','UPI'),
(5004,3,'2026-02-07','Processing','COD'),
(5005,4,'2026-02-09','Delivered','Card'),
(5006,5,'2026-02-12','Cancelled','UPI');

INSERT INTO order_items VALUES
(1,5001,201,1,599.00),(2,5001,205,2,199.00),
(3,5002,202,1,899.00),(4,5002,203,2,299.00),
(5,5003,206,1,1299.00),(6,5003,207,2,499.00),
(7,5004,204,1,749.00),(8,5004,205,3,199.00),
(9,5005,201,2,599.00),(10,5005,203,1,299.00),
(11,5006,206,1,1299.00);

-- UPDATE: update the stock after a stock count.
UPDATE products SET available_stock = 48 WHERE product_id = 201;

-- DELETE example: insert and remove a temporary test product.
INSERT INTO products VALUES (299,'Temporary Test Item','Test',1.00,0);
DELETE FROM products WHERE product_id = 299;


-- 10 SQL Practical Questions 
-- 1. Display all customers from Pune.
SELECT customer_id, customer_name, email,city
FROM customers
WHERE city = 'Pune';

-- 2. Display products with a price between ₹300 and ₹900.
SELECT product_name, price
FROM products
WHERE price BETWEEN 300 AND 900
ORDER BY price;

-- 3. Display each order with the customer name and order date.
SELECT o.order_id, c.customer_name, o.order_date, o.order_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- 4. Calculate the total value of each order.
SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
ORDER BY o.order_id;

-- 5. Find customers who have placed more than one order.
SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;

-- 6. Find the top 3 products by total quantity ordered.
SELECT p.product_name, SUM(oi.quantity) AS quantity_ordered
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY quantity_ordered DESC
LIMIT 3;

-- 7. Find products whose price is greater than the average price of all products.
SELECT product_id, product_name,price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);



-- 8. Count orders for each payment method.
SELECT payment_method, COUNT(*) AS number_of_orders
FROM orders
GROUP BY payment_method
ORDER BY number_of_orders DESC;

-- 9. Find categories whose average product price is greater than ₹500.
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 500;

-- 10. Display orders whose total value is greater than ₹1,000.
SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
HAVING SUM(oi.quantity * oi.unit_price) > 1000
ORDER BY order_total DESC;




