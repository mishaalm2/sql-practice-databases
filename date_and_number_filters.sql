DROP DATABASE IF EXISTS testers;
CREATE DATABASE testers;
USE testers;

CREATE TABLE tester (
testerName VARCHAR (50)PRIMARY KEY,
testerId INT,
testerPhoneNumber INT,
testDate DATE
);

INSERT INTO tester VALUES
 ("Sami", 10, 055123213, "2024-01-01"),
 ("Fahd", 11, 056123832, "2024-02-22"),
 ("Mohammed", 12, 052325123, "2024-03-01"),
 ("Lamar", 10, 055566123, "2010-01-01"),
 ("Rashid", 10, 053451263, "2012-01-01")
;

SELECT * FROM tester;
SELECT * FROM tester WHERE testDate <= "2012-01-01";
SELECT testerName, testerId from tester;
SELECT 1 + 1;
SELECT 2 * 90;
SELECT testerPhoneNumber, testerId FROM tester WHERE testerPhoneNumber >= 053;
SELECT 5 mod 20;
