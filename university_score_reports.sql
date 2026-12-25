-- Run university_database.sql first
USE university;
ALTER TABLE enrollment ADD COLUMN score INT;

UPDATE enrollment SET score = 92 WHERE enrollment_id = 'E001';
UPDATE enrollment SET score = 87 WHERE enrollment_id = 'E002';
UPDATE enrollment SET score = 91 WHERE enrollment_id = 'E003';
UPDATE enrollment SET score = 83 WHERE enrollment_id = 'E004';
UPDATE enrollment SET score = 95 WHERE enrollment_id = 'E005';
UPDATE enrollment SET score = 88 WHERE enrollment_id = 'E006';
UPDATE enrollment SET score = 74 WHERE enrollment_id = 'E007';
UPDATE enrollment SET score = 94 WHERE enrollment_id = 'E008';

DROP TABLE IF EXISTS exam;
CREATE TABLE exam (
    exam_id VARCHAR(10) PRIMARY KEY,
    course_id VARCHAR(10),
    instructor_id INT,
    exam_type VARCHAR(20),
    exam_date DATE,
    max_score INT,
    room_no VARCHAR(10),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (instructor_id) REFERENCES instructor(instructor_id)
);

INSERT INTO exam VALUES
('EX01', 'C101', 1001, 'Midterm', '2023-10-15', 100, 'R101'),
('EX02', 'C101', 1001, 'Final', '2023-12-20', 100, 'R101'),
('EX03', 'C102', 1003, 'Midterm', '2023-10-18', 100, 'R202'),
('EX04', 'C102', 1003, 'Final', '2023-12-22', 100, 'R202'),
('EX05', 'C103', 1002, 'Midterm', '2023-10-20', 100, 'R303'),
('EX06', 'C104', 1004, 'Final', '2023-12-15', 150, 'R404'),
('EX07', 'C105', 1005, 'Midterm', '2023-10-25', 100, 'R505');

SELECT course_id, COUNT(*) AS total_students FROM enrollment GROUP BY course_id ORDER BY total_students DESC;

SELECT dept_id, AVG(salary) AS avg_salary FROM instructor GROUP BY dept_id ORDER BY avg_salary DESC;

SELECT course_id, COUNT(*) AS total_students, SUM(score) AS total_score, AVG(score) AS avg_score FROM enrollment GROUP BY course_id ORDER BY avg_score DESC;

SELECT course_id, MAX(score) AS highest_score, MIN(score) AS lowest_score FROM enrollment GROUP BY course_id ORDER BY highest_score DESC;

SELECT instructor_id, first_name, last_name, dept_id FROM instructor WHERE last_name LIKE 'Al%';

SELECT * FROM enrollment WHERE student_name LIKE '%Al%';
SELECT * FROM enrollment WHERE student_name LIKE '%r';
SELECT * FROM enrollment WHERE student_name LIKE '___________';

SELECT * FROM exam ORDER BY exam_date ASC, exam_type ASC;

SELECT dept_id, SUM(salary) AS total_salary FROM instructor GROUP BY dept_id HAVING SUM(salary) > 22000 ORDER BY total_salary DESC;

SELECT CONCAT(first_name, ' ', last_name) AS full_name, dept_id, salary, (salary * 12) AS annual_salary FROM instructor ORDER BY annual_salary DESC;
