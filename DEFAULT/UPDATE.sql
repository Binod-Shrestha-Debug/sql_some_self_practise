CREATE TABLE department_2 (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO department_2 VALUES
(1, 'IT'),
(2, 'Management'),
(3, 'Finance'),
(4, 'Marketing');


CREATE TABLE student_2 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES department_2(department_id)
    ON UPDATE CASCADE
);

INSERT INTO student_2
VALUES
(101, 'Ram', 1),
(102, 'Shyam', 1),
(103, 'Hari', 2),
(104, 'Sita', 3),
(105, 'Gita', 4);

SELECT * FROM department_2;
SELECT * FROM student_2;

SELECT * FROM student_2 AS s
INNER JOIN department_2 AS d
ON s.department_id = d.department_id;

UPDATE department_2
SET department_id = 10
WHERE department_id = 1;


