-- Run university_database.sql, then university_score_reports.sql first
USE university;
ALTER TABLE instructor ADD COLUMN office_no VARCHAR(20);

DROP TABLE IF EXISTS enrollment_3NF;
DROP TABLE IF EXISTS course_info_3NF;
DROP TABLE IF EXISTS enrollment_2NF;
DROP TABLE IF EXISTS student_2NF;
DROP TABLE IF EXISTS student_reg_1NF;
DROP TABLE IF EXISTS student_registration;

INSERT IGNORE INTO instructor (instructor_id, first_name, last_name, dept_id, salary, hire_date, office_no)
VALUES (1007, 'Bassam', 'Al-Harbi', NULL, 8500, '2023-01-05', 'F600');

CREATE TABLE student_registration (
    student_id VARCHAR(3),
    student_name VARCHAR(60),
    courses_enrolled TEXT,
    grades TEXT,
    instructor TEXT,
    dept VARCHAR(50),
    phone VARCHAR(15),
    credits TEXT
);

INSERT IGNORE INTO student_registration VALUES
('S01', 'Ahmad Al-Qahtani', 'C101, C102', 'A, B+', '1001, 1003', 'CS, CS', '0501111111', '3, 3'),
('S02', 'Sara Hassan', 'C103', 'A-', '1002', 'Math', '0502222222', '3'),
('S03', 'Omar Malik', 'C101, C104', 'B, A', '1001, 1004', 'CS, Phys', '0503333333', '3, 4');

SELECT i.instructor_id, CONCAT(i.first_name, ' ', i.last_name) AS instructor_name, d.dept_name, i.salary
FROM department d
RIGHT JOIN instructor i ON d.dept_id = i.dept_id
ORDER BY i.salary DESC;

SELECT d.dept_name, i.instructor_id, i.first_name, i.last_name
FROM department d
LEFT JOIN instructor i ON d.dept_id = i.dept_id;

SELECT d.dept_name, i.instructor_id, i.first_name, i.last_name
FROM department d
RIGHT JOIN instructor i ON d.dept_id = i.dept_id;

SELECT d.dept_id, d.dept_name, i.instructor_id, i.first_name, i.last_name, i.salary
FROM department d
LEFT JOIN instructor i ON d.dept_id = i.dept_id
UNION
SELECT d.dept_id, d.dept_name, i.instructor_id, i.first_name, i.last_name, i.salary
FROM department d
RIGHT JOIN instructor i ON d.dept_id = i.dept_id
ORDER BY dept_id ASC, salary DESC;

SELECT i1.instructor_id AS instructor_1, i1.last_name AS name_1, i2.instructor_id AS instructor_2, i2.last_name AS name_2, i1.dept_id
FROM instructor i1
JOIN instructor i2 ON i1.dept_id = i2.dept_id AND i1.instructor_id < i2.instructor_id
ORDER BY i1.dept_id;

SELECT DISTINCT i1.instructor_id, i1.last_name, i1.dept_id, i1.salary AS higher_salary, i2.salary AS lower_salary
FROM instructor i1
JOIN instructor i2 ON i1.dept_id = i2.dept_id
WHERE i1.salary > i2.salary
ORDER BY i1.dept_id, i1.salary DESC;

SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor_name, COUNT(e.exam_id) AS total_exams
FROM exam e
RIGHT JOIN instructor i ON e.instructor_id = i.instructor_id
GROUP BY i.instructor_id, instructor_name
HAVING total_exams > 1
ORDER BY total_exams DESC;

CREATE TABLE student_reg_1NF (
    student_id VARCHAR(3),
    student_name VARCHAR(60),
    course_id VARCHAR(10),
    grade VARCHAR(5),
    instructor_id INT,
    dept VARCHAR(50),
    phone VARCHAR(15),
    credits INT,
    PRIMARY KEY (student_id, course_id)
);

INSERT IGNORE INTO student_reg_1NF VALUES
('S01', 'Ahmad Al-Qahtani', 'C101', 'A', 1001, 'CS', '0501111111', 3),
('S01', 'Ahmad Al-Qahtani', 'C102', 'B+', 1003, 'CS', '0501111111', 3),
('S02', 'Sara Hassan', 'C103', 'A-', 1002, 'Math', '0502222222', 3),
('S03', 'Omar Malik', 'C101', 'B', 1001, 'CS', '0503333333', 3),
('S03', 'Omar Malik', 'C104', 'A', 1004, 'Phys', '0503333333', 4);

CREATE TABLE student_2NF (
    student_id VARCHAR(3) PRIMARY KEY,
    student_name VARCHAR(60),
    phone VARCHAR(15)
);

CREATE TABLE enrollment_2NF (
    student_id VARCHAR(3),
    course_id VARCHAR(10),
    grade VARCHAR(5),
    instructor_id INT,
    dept VARCHAR(50),
    credits INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student_2NF(student_id)
);

INSERT IGNORE INTO student_2NF (student_id, student_name, phone)
SELECT DISTINCT student_id, student_name, phone FROM student_reg_1NF;

INSERT IGNORE INTO enrollment_2NF (student_id, course_id, grade, instructor_id, dept, credits)
SELECT student_id, course_id, grade, instructor_id, dept, credits FROM student_reg_1NF;

CREATE TABLE course_info_3NF (
    course_id VARCHAR(10) PRIMARY KEY,
    instructor_id INT,
    credits INT,
    dept VARCHAR(50)
);

CREATE TABLE enrollment_3NF (
    student_id VARCHAR(3),
    course_id VARCHAR(10),
    grade VARCHAR(5),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (course_id) REFERENCES course_info_3NF(course_id)
);

INSERT IGNORE INTO course_info_3NF (course_id, instructor_id, credits, dept)
SELECT DISTINCT course_id, instructor_id, credits, dept FROM enrollment_2NF;

INSERT IGNORE INTO enrollment_3NF (student_id, course_id, grade)
SELECT student_id, course_id, grade FROM enrollment_2NF;
