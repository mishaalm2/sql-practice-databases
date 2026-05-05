DROP DATABASE IF EXISTS storeDB;
CREATE DATABASE storeDB;
USE storeDB;

CREATE TABLE TProduct (
    prod_id INT PRIMARY KEY,
    prod_name VARCHAR(50),
    category VARCHAR(30),
    price INT
);

CREATE TABLE TCustomer (
    cust_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    age INT,
    city VARCHAR(30)
);

CREATE TABLE TOrders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    shipping_fee INT,
    prod_id INT, 
    cust_id INT, 
    FOREIGN KEY (prod_id) REFERENCES TProduct(prod_id),
    FOREIGN KEY (cust_id) REFERENCES TCustomer(cust_id)
);

INSERT INTO TProduct VALUES 
(1, 'Laptop', 'Electronics', 6767),
(2, 'Headphones', 'Electronics', 670),
(3, 'Coffee Mug', 'Kitchen', 67);

INSERT INTO TCustomer VALUES 
(101, 'Mishaal Khalid', 21, 'Jeddah'),
(102, 'Sample Customer', 67, 'Makkah'),
(103, 'Sample Customer 2', 20, 'Jeddah');

INSERT INTO TOrders VALUES 
(1001, '2023-11-01', 10, 1, 101),
(1002, '2023-11-05', 5, 3, 102),
(1003, '2023-11-10', 15, 2, 101);

-- 1. INNER JOIN: Retrieve order_id, order_date, and prod_name for all orders
SELECT o.order_id, o.order_date, p.prod_name
FROM TOrders o
INNER JOIN TProduct p ON o.prod_id = p.prod_id;

-- 2. SIMPLE SUBQUERY: Retrieve prod_name and price of products > average price
SELECT prod_name, price
FROM TProduct
WHERE price > (SELECT AVG(price) FROM TProduct);

-- 3. SUBQUERY WITH IN: Retrieve cust_name of customers who placed at least one order
SELECT cust_name
FROM TCustomer
WHERE cust_id IN (SELECT cust_id FROM TOrders);
