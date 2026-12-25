DROP DATABASE IF EXISTS Company;

CREATE DATABASE Company;

USE Company;

CREATE TABLE Employee (
    Employee_id int AUTO_INCREMENT PRIMARY KEY,
    First_name VARCHAR(50),
    Last_name VARCHAR(50),
    Salary int,
    Joining_date Date,
    Departement VARCHAR(50)
);

CREATE TABLE reward (
    Employee_ref_id int,
    date_reward Date,
    amount int,
    FOREIGN KEY (Employee_ref_id) REFERENCES Employee (Employee_id)
);

INSERT INTO Employee (Employee_id, First_name, Last_name, Salary, Joining_date, Departement)
VALUES (1, 'Bob', 'Kinto', 1000000, '2019-01-20', 'Finance');

INSERT INTO Employee (Employee_id, First_name, Last_name, Salary, Joining_date, Departement)
VALUES (2, 'Jerry', 'Kansxo', 6000000, '2019-01-15', 'IT');

INSERT INTO Employee (Employee_id, First_name, Last_name, Salary, Joining_date, Departement)
VALUES (3, 'Philip', 'Jose', 8900000, '2019-02-05', 'Banking');

INSERT INTO Employee (Employee_id, First_name, Last_name, Salary, Joining_date, Departement)
VALUES (4, 'John', 'Abraham', 2000000, '2019-02-25', 'Insurance');

INSERT INTO Employee (Employee_id, First_name, Last_name, Salary, Joining_date, Departement)
VALUES (5, 'Michael', 'Mathew', 2200000, '2019-02-28', 'Finance');

INSERT INTO reward (Employee_ref_id, date_reward, amount)
VALUES (1, '2019-05-11', 1000);

INSERT INTO reward (Employee_ref_id, date_reward, amount)
VALUES (2, '2019-02-15', 5000);

INSERT INTO reward (Employee_ref_id, date_reward, amount)
VALUES (3, '2019-04-22', 2000);

INSERT INTO reward (Employee_ref_id, date_reward, amount)
VALUES (1, '2019-06-20', 8000);

/* Get all employees */
SELECT * FROM Employee;

/* First and Last Name */
SELECT First_name, Last_name FROM Employee;

/* Alias Name */
SELECT First_name AS "Employee Name" FROM employee;

/* Lowercase Last Name */
SELECT LOWER(Last_name) FROM employee;

/* Uppercase Last Name */
SELECT UPPER(Last_name) FROM employee;

/* Unique Department */
SELECT DISTINCT Departement FROM employee;

/* Substring */
SELECT SUBSTRING(First_name, 1, 4) FROM employee;
