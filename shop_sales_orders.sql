DROP DATABASE IF EXISTS shop;
CREATE DATABASE shop;
USE shop;

CREATE TABLE salesman (
    salesman_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    commission DECIMAL(4,2)
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50),
    grade INT,
    salesman_id INT,
    FOREIGN KEY (salesman_id) REFERENCES salesman(salesman_id)
);

CREATE TABLE orders (
    ord_no INT PRIMARY KEY,
    purch_amt DECIMAL(10,2),
    ord_date DATE,
    customer_id INT,
    salesman_id INT,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (salesman_id) REFERENCES salesman(salesman_id)
);

INSERT INTO salesman VALUES (5001, 'James Hoog', 'New York', 0.15);
INSERT INTO salesman VALUES (5002, 'Nail Knite', 'Paris', 0.13);
INSERT INTO salesman VALUES (5005, 'Pit Alex', 'London', 0.11);
INSERT INTO salesman VALUES (5006, 'Mc Lyon', 'Paris', 0.14);
INSERT INTO salesman VALUES (5007, 'Paul Adam', 'Rome', 0.13);
INSERT INTO salesman VALUES (5003, 'Lauson Hen', 'San Jose', 0.12);

INSERT INTO customer VALUES (3002, 'Nick Rimando', 'New York', 100, 5001);
INSERT INTO customer VALUES (3007, 'Brad Davis', 'New York', 200, 5001);
INSERT INTO customer VALUES (3005, 'Graham Zusi', 'California', 200, 5002);
INSERT INTO customer VALUES (3008, 'Julian Green', 'London', 300, 5002);
INSERT INTO customer VALUES (3004, 'Fabian Johnson', 'Paris', 300, 5006);
INSERT INTO customer VALUES (3009, 'Geoff Cameron', 'Berlin', 100, 5003);
INSERT INTO customer VALUES (3003, 'Jozy Altidor', 'Moscow', 200, 5007);

INSERT INTO orders VALUES (70001, 150.5, '2012-10-05', 3005, 5002);
INSERT INTO orders VALUES (70002, 65.26, '2012-10-05', 3002, 5001);
INSERT INTO orders VALUES (70004, 110.5, '2012-08-17', 3009, 5003);
INSERT INTO orders VALUES (70005, 2400.6, '2012-07-27', 3007, 5001);
INSERT INTO orders VALUES (70007, 948.5, '2012-09-10', 3005, 5002);
INSERT INTO orders VALUES (70008, 5760, '2012-09-10', 3002, 5001);

SELECT concat(name, " - ", city) AS bios FROM salesman;

SELECT * FROM orders RIGHT JOIN customer
 ON orders.customer_id = customer.customer_id;

SELECT * FROM orders RIGHT JOIN customer
 ON orders.customer_id = customer.customer_id;

SELECT ord_no, purch_amt, ord_date FROM orders INNER JOIN customer
 ON orders.customer_id = customer.customer_id;

SELECT * FROM orders INNER JOIN customer
 ON orders.customer_id = customer.customer_id;

SELECT SUM(purch_amt), customer_id FROM orders GROUP BY customer_id;

SELECT COUNT(purch_amt), ord_date FROM orders GROUP BY ord_date;
SELECT MAX(purch_amt), ord_date FROM orders GROUP BY ord_date;
SELECT SUM(purch_amt), ord_date FROM orders GROUP BY ord_date;

SELECT ord_no, ord_date, purch_amt FROM orders
WHERE purch_amt >
(SELECT AVG(purch_amt) FROM orders);

SELECT ord_no, ord_date,
(SELECT AVG(purch_amt) FROM orders)
 AS "avg order amnt" FROM orders;

SELECT * FROM salesman AS a
INNER JOIN customer AS b
ON a.name = b.cust_name;

SELECT * FROM salesman;
SELECT name, city FROM salesman WHERE city = 'Paris';
SELECT ord_date, salesman_id, ord_no, purch_amt FROM orders;
SELECT * FROM orders WHERE ord_date = '2012-10-05';
SELECT DISTINCT salesman_id FROM orders;
SELECT ord_no, purch_amt, salesman_id, ord_date FROM orders WHERE purch_amt BETWEEN 65 AND 270;
SELECT customer_id, cust_name, city, grade FROM customer WHERE grade = 200;
SELECT customer_id, city FROM customer WHERE city = 'New York';
SELECT 10 + 15;
SELECT 10 + 15 - 5 * 2;
SELECT POWER(2,4);
