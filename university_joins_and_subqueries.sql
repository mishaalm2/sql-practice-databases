CREATE DATABASE IF NOT EXISTS university1;
USE university1;

CREATE TABLE IF NOT EXISTS department (
    dept_id VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(50),
    building VARCHAR(50),
    budget DECIMAL(15,2),
    dean_name VARCHAR(60)
);

CREATE TABLE IF NOT EXISTS instructor (
    instructor_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id VARCHAR(10),
    salary DECIMAL(15,2),
    office_no VARCHAR(20),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE IF NOT EXISTS course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100),
    dept_id VARCHAR(10),
    credits INT,
    description TEXT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE IF NOT EXISTS enrollment (
    enrollment_id VARCHAR(10) PRIMARY KEY,
    student_name VARCHAR(100),
    course_id VARCHAR(10),
    instructor_id INT,
    grade VARCHAR(5),
    enroll_date DATE,
    score INT,
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (instructor_id) REFERENCES instructor(instructor_id)
);

CREATE TABLE IF NOT EXISTS exam (
    exam_id VARCHAR(10) PRIMARY KEY,
    course_id VARCHAR(10),
    instructor_id INT,
    exam_type VARCHAR(20),
    exam_date DATE,
    max_score INT,
    room_no VARCHAR(20),
    duration VARCHAR(20),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (instructor_id) REFERENCES instructor(instructor_id)
);

INSERT IGNORE INTO department (dept_id, dept_name, building, budget, dean_name) VALUES
('D01', 'Computer Science', 'Block A', 500000, 'Dr. Saleh Al-Amri'),
('D02', 'Mathematics', 'Block B', 300000, 'Dr. Layla Hamdan'),
('D03', 'Physics', 'Block C', 400000, 'Dr. Nasser Al-Qahtani'),
('D04', 'Business', 'Block D', 600000, 'Dr. Fatima Al-Rashidi'),
('D05', 'Chemistry', 'Block E', 350000, 'Dr. Ibrahim Mubarak');

INSERT IGNORE INTO instructor (instructor_id, first_name, last_name, dept_id, salary, office_no) VALUES
(1001, 'Ahmed', 'Al-Otaibi', 'D01', 12000, 'A101'),
(1002, 'Sara', 'Al-Ghamdi', 'D02', 10000, 'B205'),
(1003, 'Khalid', 'Al-Zahrani', 'D01', 14000, 'A103'),
(1004, 'Mona', 'Hassan', 'D03', 11000, 'C310'),
(1005, 'Omar', 'Al-Shehri', 'D04', 13000, 'D412'),
(1006, 'Rania', 'Al-Juhani', 'D05', 9500, 'E501');

INSERT IGNORE INTO course (course_id, course_name, dept_id, credits, description) VALUES
('C101', 'Intro to Databases', 'D01', 3, 'Fundamentals of relational DB'),
('C102', 'Data Structures', 'D01', 3, 'Arrays, trees, graphs'),
('C103', 'Linear Algebra', 'D02', 3, 'Matrices and vector spaces'),
('C104', 'Quantum Mechanics', 'D03', 4, 'Wave functions and operators'),
('C105', 'Business Analytics', 'D04', 3, 'Data-driven decisions'),
('C106', 'Organic Chemistry', 'D05', 4, 'Carbon compound reactions'),
('C107', 'Machine Learning', 'D01', 3, 'Statistical learning models');

INSERT IGNORE INTO enrollment (enrollment_id, student_name, course_id, instructor_id, grade, enroll_date, score) VALUES
('E001', 'Faisal Nasser', 'C101', 1001, 'A', '2023-09-01', 92),
('E002', 'Reem Al-Dossari', 'C102', 1003, 'B+', '2023-09-01', 87),
('E003', 'Youssef Badr', 'C103', 1002, 'A-', '2023-09-05', 91),
('E004', 'Hana Al-Malki', 'C101', 1001, 'B', '2023-09-01', 83),
('E005', 'Tariq Saud', 'C104', 1004, 'A', '2023-09-08', 95),
('E006', 'Noura Fadl', 'C105', 1005, 'B+', '2023-09-10', 88),
('E007', 'Ali Ibrahim', 'C102', 1003, 'C+', '2023-09-01', 74),
('E008', 'Dana Al-Qahtani', 'C103', 1002, 'A', '2023-09-05', 94),
('E009', 'Majed Al-Harbi', 'C107', 1001, 'B', '2023-09-12', 81),
('E010', 'Lina Turki', 'C106', 1006, 'A-', '2023-09-12', 90);

INSERT IGNORE INTO exam (exam_id, course_id, instructor_id, exam_type, exam_date, max_score, room_no, duration) VALUES
('EX01', 'C101', 1001, 'Midterm', '2023-10-15', 100, 'R101', '120 min'),
('EX02', 'C101', 1001, 'Final', '2023-12-20', 100, 'R101', '180 min'),
('EX03', 'C102', 1003, 'Midterm', '2023-10-18', 100, 'R202', '120 min'),
('EX04', 'C102', 1003, 'Final', '2023-12-22', 100, 'R202', '180 min'),
('EX05', 'C103', 1002, 'Midterm', '2023-10-20', 100, 'R303', '120 min'),
('EX06', 'C104', 1004, 'Final', '2023-12-15', 150, 'R404', '180 min'),
('EX07', 'C105', 1005, 'Midterm', '2023-10-25', 100, 'R505', '120 min'),
('EX08', 'C107', 1001, 'Final', '2023-12-18', 100, 'R101', '180 min');

SELECT e.student_name, c.course_name,
CONCAT(i.first_name, ' ', i.last_name) AS instructor_name, e.grade, e.score
FROM enrollment e INNER JOIN course c ON e.course_id = c.course_id
INNER JOIN instructor i
ON e.instructor_id = i.instructor_id
ORDER BY e.score DESC;

SELECT i.instructor_id,
CONCAT(i.first_name, ' ', i.last_name) AS full_name, d.dept_name, d.building, i.salary
 FROM instructor i INNER JOIN department d
 ON i.dept_id = d.dept_id
 ORDER BY i.salary DESC;

SELECT c.course_id, c.course_name,
COUNT(e.enrollment_id) AS total_students
FROM course c LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name ORDER BY total_students DESC;

SELECT d.dept_name,
COUNT(i.instructor_id) AS instructor_count, AVG(i.salary)
AS avg_salary FROM department d INNER JOIN instructor i ON d.dept_id = i.dept_id
GROUP BY d.dept_id, d.dept_name HAVING COUNT(i.instructor_id) > 1 ORDER BY avg_salary DESC;

SELECT instructor_id, first_name, last_name, salary
FROM instructor WHERE salary > (SELECT AVG(salary)
FROM instructor) ORDER BY salary DESC;

SELECT enrollment_id, student_name, course_id, grade, score
FROM enrollment WHERE course_id IN (SELECT course_id
FROM course WHERE dept_id = 'D01');

SELECT course_id, course_name, dept_id FROM course
WHERE course_id NOT IN (SELECT DISTINCT course_id FROM exam);

SELECT course_id, avg_score FROM (SELECT course_id, AVG(score)
AS avg_score FROM enrollment GROUP BY course_id) AS course_avg
WHERE avg_score = (SELECT MAX(avg_score) FROM (SELECT AVG(score) AS avg_score
FROM enrollment GROUP BY course_id) AS inner_alias);

SELECT d.dept_name,
COUNT(DISTINCT i.instructor_id) AS instructor_count,
COUNT(e.enrollment_id) AS student_count, AVG(e.score) AS avg_score,
 SUM(DISTINCT i.salary) * 12 AS annual_salary_budget FROM department d INNER JOIN instructor i
 ON d.dept_id = i.dept_id INNER JOIN enrollment e ON i.instructor_id = e.instructor_id
 GROUP BY d.dept_id, d.dept_name ORDER BY avg_score DESC;
