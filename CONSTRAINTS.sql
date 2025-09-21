CREATE DATABASE colleges;
USE colleges;

CREATE TABLE students 
(roll_no INT PRIMARY KEY,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(1),
city VARCHAR(50)
);

INSERT INTO students 
(roll_no, name , marks, grade, city) VALUES 
(101, 'Anil', 78, 'C', 'Pune'),
(102, 'Bhumika', 93, 'A', 'Mumbai'),
(103, 'Cheetan', 85, 'B', 'Mumbai'),
(104, 'Dhrub', 96, 'A', 'Delhi'),
(105, 'Emanuel', 12, 'F', 'Delhi'),
(106, 'Farah', 82, 'B', 'Delhi');

SELECT * FROM students;

SELECT name,city FROM students;
SELECT DISTINCT city FROM students;

SELECT * FROM students
WHERE marks>80;

SELECT * FROM students
WHERE CITY="Mumbai";

SELECT * FROM students
WHERE marks>90 AND city="Mumbai";

SELECT * FROM students
WHERE marks>90 OR city="Mumbai";

SELECT * FROM students
WHERE marks+10 > 100;

SELECT * FROM students
WHERE marks BETWEEN 80 AND 90;

SELECT * FROM students
WHERE CITY IN("Mumbai", "Patna", "Delhi");

SELECT * FROM students
WHERE CITY NOT IN("Mumbai", "Patna", "Delhi");

SELECT * FROM students
LIMIT 3;

SELECT * FROM students
ORDER BY city ASC;

SELECT * FROM students
ORDER BY marks ASC;

SELECT MAX(marks)
FROM students;

SELECT MIN(marks)
FROM students;

SELECT AVG(marks)
FROM students;

SELECT COUNT(roll_nO)
FROM students;

SELECT city , COUNT(roll_no)
FROM students
GROUP BY city;

SELECT city , AVG(marks)
FROM students
GROUP BY city;

SELECT city, AVG(marks)
FROM students
GROUP BY city 
ORDER BY AVG(marks) DESC;

SELECT city, COUNT(roll_no)
FROM students
GROUP BY city
HAVING MAX(marks > 90);

SELECT city 
FROM students 
WHERE grade = 'A'
GROUP BY city
HAVING MAX(marks >= 93)
ORDER BY city ASC;

SET SQL_SAFE_UPDATES = 0;

UPDATE students
SET grade = 'O'
WHERE grade = 'A';

SELECT * FROM students;

UPDATE students
SET marks = 88
WHERE roll_no = 105;

UPDATE students
SET grade = 'B'
WHERE marks BETWEEN 80 AND 90;

UPDATE students
SET marks = marks + 1;

UPDATE students 
SET marks = 12
WHERE ROLL_NO = 105;

DELETE FROM students 
WHERE marks<33;