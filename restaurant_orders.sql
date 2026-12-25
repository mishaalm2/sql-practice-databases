DROP DATABASE IF EXISTS restaurant_orders;
CREATE DATABASE restaurant_orders;
USE restaurant_orders;

CREATE TABLE employees (
employee_id INT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
hourly_pay DECIMAL (5, 2),
hire_date DATE
);

DROP TABLE IF EXISTS talabat;

CREATE TABLE talabat (
talab_no INT PRIMARY KEY,
buying_amt DECIMAL (10, 2),
talab_date DATE,
cashier_id INT
);

INSERT INTO employees VALUES (1, "Eugene", "Krabs", 12.50, "2023-01-02"),
(2, "Sponge", "Bob", 46.99, "2026-01-20"),
(3, "Squid", "Ward", 2.50, "2012-04-22") ;
INSERT INTO employees (employee_id, first_name, last_name) VALUES (4, "Sheldon", "Plankton");
/*
INSERT INTO employees VALUES (2, "Sponge", "Bob", 46.99, "2026-01-20");
INSERT INTO employees VALUES (3, "Squid", "Ward", 2.50, "2012-04-22");
*/
INSERT INTO talabat VALUES (0001, 22.50, "2026-01-20", 1);
INSERT INTO talabat VALUES (0002, 33.50, "2023-08-11", 1);
INSERT INTO talabat VALUES (0003, 14.50, "2022-07-22", 2);
INSERT INTO talabat VALUES (0004, 25.50, "2044-12-14", 3);
INSERT INTO talabat VALUES (0005, 2.50, "2222-09-02", 2);
INSERT INTO talabat VALUES (0006, 1.50, "2016-01-09", 1);

/*
SELECT * FROM employees;
SELECT last_name, first_name FROM employees;
SELECT * FROM employees WHERE hourly_pay > 10.50;
SELECT 3+9;
SELECT 2*5;
SELECT * FROM employees WHERE hire_date > "2024-01-01";
*/

SELECT * FROM talabat;
SELECT * FROM talabat WHERE talab_date < "2025-01-01";
SELECT * FROM talabat WHERE buying_amt <= 5.00;
SELECT 2 + 8 * 4 + 2 / 2;
SELECT 5 mod 6;
SELECT talab_date FROM talabat WHERE buying_amt <= 20;
SELECT * FROM talabat WHERE talab_date > '2025-01-01';
SELECT * FROM talabat WHERE buying_amt <=15 ORDER BY talab_no DESC;
SELECT * FROM talabat WHERE talab_date = '2016-01-09';
SELECT DISTINCT * FROM talabat;
SELECT * FROM talabat WHERE buying_amt BETWEEN 20 AND 30;
