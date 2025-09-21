USE colleges;

SET FOREIGN_KEY_CHECKS = 1;


CREATE TABLE dept
(id INT PRIMARY KEY,
name VARCHAR(50)) ENGINE=InnoDB;

INSERT INTO dept
(id, name) VALUES
(101, 'IT'),
(102, 'ENGLISH');

UPDATE dept
SET id = 110
WHERE id = 102;

SELECT * FROM dept;

CREATE TABLE teacher
(id INT PRIMARY KEY,
name VARCHAR(50),
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES dept(id)
ON DELETE CASCADE
ON UPDATE CASCADE
)ENGINE=InnoDB;

INSERT INTO teacher
(id, name, dept_id) VALUES
(101, 'Adam', 101),
(102, 'Eve', 102);

SELECT * FROM teacher;

