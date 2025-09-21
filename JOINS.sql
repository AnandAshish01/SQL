USE COLLEGE;

CREATE TABLE student
(id INT,
name VARCHAR(50));

INSERT INTO student
(id, name) VALUES 
(101, "Bob"),
(102, "Adam"),
(103, "Casey");

SELECT * FROM student;

CREATE TABLE course
(id INT,
course VARCHAR(50));

INSERT INTO course
(id, course) VALUES 
(102, "English"),
(105, "Math"),
(103, "Science"),
(107, "Computer Science");

SELECT * FROM course;

SELECT *
FROM student
LEFT JOIN course
ON student.id = course.id;


