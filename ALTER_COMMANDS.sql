USE COLLEGE;

CREATE TABLE informations
(roll_no INT PRIMARY KEY,
name VARCHAR(50),
grade VARCHAR(50),
course VARCHAR(40));

INSERT INTO informations
(roll_no, name, grade, course) VALUES
(001, "Ashish Anand", "A+", "Computer Science"),
(002, "Keshav Singh", "O", "Computer Science"),
(003, "Prince Kumar", "A", "BPharma"),
(004, "Adarsh Kumar", "B+", "Civil"),
(005, "Aadya", "B", "Electrical"),
(006, "Nitish Kumar", "O", "MBBS");

SELECT * FROM informations;

ALTER TABLE  informations 
ADD COLUMN age INT DEFAULT 20;

ALTER TABLE  informations
DROP COLUMN age;

ALTER TABLE  informations
RENAME TO infos;

SELECT * FROM infos;

ALTER TABLE infos
CHANGE COLUMN course branch VARCHAR(255);

ALTER TABLE infos
MODIFY COLUMN grade VARCHAR(255);

DROP TABLE infos;

TRUNCATE TABLE infos;

ALTER TABLE infos
CHANGE COLUMN name full_name VARCHAR(80);

DELETE FROM infos
WHERE roll_no>004;

ALTER TABLE infos
DROP COLUMN grade;
