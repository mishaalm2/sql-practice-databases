DROP DATABASE IF EXISTS muroor;
CREATE DATABASE muroor;
USE muroor;

CREATE TABLE muroorDETAILS(
muroorID INT PRIMARY KEY,
muroorName VARCHAR(50),
    muroorNUMBER INT,
    salary INT
);

CREATE TABLE signalColor(
signalNUMBER INT PRIMARY KEY,
signalSTOP VARCHAR(50),
signalWAIT VARCHAR(50),
signalGO VARCHAR(50)
);
 CREATE TABLE signalLocation(
signalLocate VARCHAR(50),
signalDate DATE

 );

 INSERT INTO muroorDETAILS VALUES
 (1, 'Ahmed', 10, 1200),
 (2, 'Abdullah', 20, 1230),
 (3, 'Fahd', 30, 1000),
 (4, 'Sami', 40, 4000);

 INSERT INTO signalColor VALUES
 (1,'STOP!','WAIT.','GO!'),
 (2,'WAIT.','GO!','STOP!'),
 (3,'GO!','WAIT.','STOP!');

INSERT INTO signalLocation VALUES
('Jeddah', '2020-01-01'),
('Riyadh', '2025-02-11'),
('Tabuk', '2030-12-20');

SELECT * FROM muroorDETAILS;
SELECT salary FROM muroorDETAILS where salary > 1212;

SELECT * FROM signalLocation where signalDate > '2022-01-01';
