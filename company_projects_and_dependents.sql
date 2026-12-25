DROP DATABASE IF EXISTS new_company;
CREATE DATABASE new_company;
USE new_company;

CREATE TABLE DEPARTMENT (
dname varchar(25) NOT NULL,
dnumber int NOT NULL,
mgrssn char(9) NOT NULL,
mgrstartdate DATE,
CONSTRAINT pk_Department PRIMARY KEY (dnumber),
CONSTRAINT uk_dname UNIQUE (dname)
);

CREATE TABLE EMPLOYEE (
fname varchar(15) NOT NULL,
minit varchar(1),
lname varchar(15) NOT NULL,
ssn char(9),
bdate date,
address varchar(50),
sex char,
salary decimal(10,2),
superssn char(9),
dno int,
CONSTRAINT pk_employee PRIMARY KEY (ssn),
CONSTRAINT fk_employee_department FOREIGN KEY (dno) REFERENCES DEPARTMENT(dnumber)
);

CREATE TABLE DEPENDENT (
essn char(9),
dependent_name varchar(15),
sex char,
bdate date,
relationship varchar(8),
CONSTRAINT pk_dependent PRIMARY KEY (essn, dependent_name),
CONSTRAINT fk_dependent_employee FOREIGN KEY (essn) REFERENCES EMPLOYEE(ssn)
);

CREATE TABLE DEPT_LOCATIONS (
dnumber int,
dlocation varchar(15),
CONSTRAINT pk_deptlocations PRIMARY KEY (dnumber, dlocation),
CONSTRAINT fk_deptlocations_department FOREIGN KEY (dnumber) REFERENCES DEPARTMENT(dnumber)
);

CREATE TABLE PROJECT (
pname varchar(25) NOT NULL,
pnumber int,
plocation varchar(15),
dnum int NOT NULL,
CONSTRAINT pk_project PRIMARY KEY (pnumber),
CONSTRAINT uk_pname UNIQUE (pname),
CONSTRAINT fk_project_department FOREIGN KEY (dnum) REFERENCES DEPARTMENT(dnumber)
);

CREATE TABLE WORKS_ON (
essn char(9),
pno int,
hours decimal(4,1),
CONSTRAINT pk_workson PRIMARY KEY (essn,pno),
CONSTRAINT fk_workson_employee FOREIGN KEY (essn) REFERENCES EMPLOYEE (ssn),
CONSTRAINT fk_workson_project FOREIGN KEY (pno) REFERENCES PROJECT(pnumber)
);

ALTER TABLE EMPLOYEE
ADD CONSTRAINT fk_employee_employee FOREIGN KEY (superssn) REFERENCES EMPLOYEE(ssn);

SET FOREIGN_KEY_CHECKS=0;

INSERT INTO DEPARTMENT VALUES
('Headquarters', 1, '888665555', '1981-06-19'),
('Administration', 4, '987654321', '1995-01-01'),
('Research', 5, '333445555', '1988-05-22');

INSERT INTO EMPLOYEE VALUES
('John', 'B', 'Smith', '123456789', '1965-01-09', '731 Fondren, Houston, TX', 'M', 30000, '333445555', 5),
('Franklin', 'T', 'Wong', '333445555', '1955-12-08', '638 Voss, Houston, TX', 'M', 40000, '888665555', 5),
('Alicia', 'J', 'Zelaya', '999887777', '1968-01-19', '3321 Castle, Spring, TX', 'F', 25000, '987654321', 4),
('Jennifer', 'S', 'Wallace', '987654321', '1941-06-20', '291 Berry, Bellaire, TX', 'F', 43000, '888665555', 4),
('Ramesh', 'K', 'Narayan', '666884444', '1962-09-15', '975 Fire Oak, Humble, TX', 'M', 38000, '333445555', 5),
('Joyce', 'A', 'English', '453453453', '1972-07-31', '5631 Rice, Houston, TX', 'F', 25000, '333445555', 5),
('Ahmad', 'V', 'Jabbar', '987987987', '1969-03-29', '980 Dallas, Houston, TX', 'M', 25000, '987654321', 4),
('James', 'E', 'Borg', '888665555', '1937-11-10', '450 Stone, Houston, TX', 'M', 55000, NULL, 1);

INSERT INTO DEPT_LOCATIONS VALUES
(1, 'Houston'),
(4, 'Stafford'),
(5, 'Bellaire'),
(5, 'Sugarland'),
(5, 'Houston');

INSERT INTO PROJECT VALUES
('ProductX', 1, 'Bellaire', 5),
('ProductY', 2, 'Sugarland', 5),
('ProductZ', 3, 'Houston', 5),
('Computerization', 10, 'Stafford', 4),
('Reorganization', 20, 'Houston', 1),
('Newbenefits', 30, 'Stafford', 4);

INSERT INTO WORKS_ON VALUES
('123456789', 1, 32.5),
('123456789', 2, 7.5),
('666884444', 3, 40.0),
('453453453', 1, 20.0),
('453453453', 2, 20.0),
('333445555', 2, 10.0),
('333445555', 3, 10.0),
('333445555', 10, 10.0),
('333445555', 20, 10.0),
('999887777', 30, 30.0),
('999887777', 10, 10.0),
('987987987', 10, 35.0),
('987987987', 30, 5.0),
('987654321', 30, 20.0),
('987654321', 20, 15.0),
('888665555', 20, NULL);

INSERT INTO DEPENDENT VALUES
('333445555', 'Alice', 'F', '1986-04-05', 'Daughter'),
('333445555', 'Theodore', 'M', '1983-10-25', 'Son'),
('333445555', 'Joy', 'F', '1958-05-03', 'Spouse'),
('987654321', 'Abner', 'M', '1942-02-28', 'Spouse'),
('123456789', 'Michael', 'M', '1988-01-04', 'Son'),
('123456789', 'Alice', 'F', '1988-12-30', 'Daughter'),
('123456789', 'Elizabeth', 'F', '1967-05-05', 'Spouse');

SET FOREIGN_KEY_CHECKS=1;

SELECT * FROM EMPLOYEE;
SELECT 2 + 8 * 4 + 2 / 2;
SELECT 5 mod 6;
SELECT * FROM PROJECT;
