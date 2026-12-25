DROP DATABASE IF EXISTS university;
CREATE DATABASE university;
USE university;

CREATE TABLE department (
    dept_id VARCHAR(3) PRIMARY KEY,
    dept_name VARCHAR(50),
    building VARCHAR(50),
    budget INT
);

CREATE TABLE instructor (
    instructor_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id VARCHAR(3),
    salary INT,
    hire_date DATE,
    CONSTRAINT fk_instructor_dept FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE course (
    course_id VARCHAR(5) PRIMARY KEY,
    course_name VARCHAR(50),
    dept_id VARCHAR(3),
    credits INT,
    CONSTRAINT fk_course_dept FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE enrollment (
    enrollment_id VARCHAR(5) PRIMARY KEY,
    student_name VARCHAR(50),
    course_id VARCHAR(5),
    instructor_id INT,
    grade VARCHAR(2),
    enroll_date DATE,
    CONSTRAINT fk_enroll_course FOREIGN KEY (course_id) REFERENCES course(course_id),
    CONSTRAINT fk_enroll_instructor FOREIGN KEY (instructor_id) REFERENCES instructor(instructor_id)
);

INSERT INTO department VALUES
('D01', 'Computer Science', 'Block A', 500000),
('D02', 'Mathematics', 'Block B', 300000),
('D03', 'Physics', 'Block C', 400000),
('D04', 'Business', 'Block D', 600000);

INSERT INTO instructor VALUES
(1001, 'Ahmed', 'Al-Otaibi', 'D01', 12000, '2015-08-01'),
(1002, 'Sara', 'Al-Ghamdi', 'D02', 10000, '2017-01-15'),
(1003, 'Khalid', 'Al-Zahrani', 'D01', 14000, '2012-09-10'),
(1004, 'Mona', 'Hassan', 'D03', 11000, '2019-03-22'),
(1005, 'Omar', 'Al-Shehri', 'D04', 13000, '2016-06-30');

INSERT INTO course VALUES
('C101', 'Intro to Databases', 'D01', 3),
('C102', 'Data Structures', 'D01', 3),
('C103', 'Linear Algebra', 'D02', 3),
('C104', 'Quantum Mechanics', 'D03', 4),
('C105', 'Business Analytics', 'D04', 3);

INSERT INTO enrollment VALUES
('E001', 'Faisal Nasser', 'C101', 1001, 'A', '2023-09-01'),
('E002', 'Reem Al-Dossari', 'C102', 1003, 'B+', '2023-09-01'),
('E003', 'Youssef Badr', 'C103', 1002, 'A-', '2023-09-05'),
('E004', 'Hana Al-Malki', 'C101', 1001, 'B', '2023-09-01'),
('E005', 'Tariq Saud', 'C104', 1004, 'A', '2023-09-08'),
('E006', 'Noura Fadl', 'C105', 1005, 'B+', '2023-09-10'),
('E007', 'Ali Ibrahim', 'C102', 1003, 'C+', '2023-09-01'),
('E008', 'Dana Al-Qahtani', 'C103', 1002, 'A', '2023-09-05');

SELECT LEFT(last_name, 4) FROM instructor;
SELECT COUNT(DISTINCT salary) FROM instructor;

SELECT MAX(salary) FROM instructor;

SELECT * FROM instructor WHERE salary > ( SELECT AVG(salary) FROM instructor);

SELECT * FROM course JOIN enrollment;

SELECT enrollment_id, student_name FROM enrollment WHERE enroll_date >= 2023-09-03;

SELECT * FROM instructor;

SELECT first_name, last_name, salary FROM instructor;

SELECT course_name AS "Course Title" FROM course;

SELECT LEFT(last_name, 4) FROM instructor;

SELECT UPPER(dept_name) FROM department;

SELECT DISTINCT building FROM department;

SELECT * FROM instructor WHERE salary BETWEEN 11000 AND 14000;

SELECT * FROM instructor WHERE dept_id IN ('D01', 'D04');

SELECT * FROM enrollment WHERE grade NOT IN ('A', 'A-');

SELECT course_id, course_name, credits FROM course WHERE dept_id != 'D01';

DESCRIBE instructor;
DESCRIBE enrollment;

SHOW DATABASES;

SELECT * FROM company.employee;

SELECT 500000/4 + 2500;
SELECT POWER(3, 5);
SELECT SQRT(625);
SELECT MOD(47, 6);
SELECT (14000-12000) * 12;

SELECT CONCAT(first_name, ' ', last_name) AS "Full Name" FROM instructor;

SELECT instructor_id, first_name, last_name, hire_date
FROM instructor
WHERE hire_date < '2017-01-01';

SELECT student_name, course_id, enroll_date
FROM enrollment
WHERE enroll_date BETWEEN '2023-09-01' AND '2023-09-30';

SELECT * FROM instructor
WHERE hire_date <= '2018-01-01';
