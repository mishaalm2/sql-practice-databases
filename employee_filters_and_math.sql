DROP DATABASE IF EXISTS comm;

CREATE DATABASE comm;

USE comm;

CREATE TABLE Employeee (
    empID integer,
    ename VARCHAR(30),
    city VARCHAR(25),
    salary decimal(10,2),
    Department VARCHAR(20)
);

INSERT INTO Employeee VALUES (1, 'Mohammad', 'Makkah', 10000, 'IT');
INSERT INTO Employeee VALUES (2, 'Hamed', 'Jeddah', 1000, 'HR');
INSERT INTO Employeee VALUES (3, 'Abdullah', 'Makkah', 15000, 'Banking');
INSERT INTO Employeee VALUES (4, 'Eman', 'Makkah', 20000, 'IT');

SELECT * FROM comm.Employeee;

SELECT empId, ename FROM comm.Employeee;

SELECT DISTINCT city FROM comm.Employeee;

SELECT * FROM Employeee WHERE salary BETWEEN 10000 AND 50000;
SELECT * FROM Employeee WHERE Department IN ('IT', 'Banking');
SELECT * FROM Employeee WHERE Department NOT IN ('IT', 'Banking');
SELECT * FROM Employeee WHERE Department = 'IT' OR Department = 'Finance';

SELECT 3*4;
SELECT Power(10, 2);
SELECT Log(5, 2);
SELECT Sqrt(100);
SELECT Sin(100);
SELECT Cos(100);
SELECT Mod(8, 3);
SELECT PI();
