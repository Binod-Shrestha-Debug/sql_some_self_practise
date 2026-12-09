CREATE TABLE department_1 (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO department_1 VALUES
(1, 'IT'),
(2, 'Management'),
(3, 'Finance'),
(4, 'Marketing');


CREATE TABLE student_1 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES department_1(department_id)
    ON DELETE CASCADE
);

INSERT INTO student_1
VALUES
(101, 'Ram', 1),
(102, 'Shyam', 1),
(103, 'Hari', 2),
(104, 'Sita', 3),
(105, 'Gita', 4);

SELECT * FROM department_1;
SELECT * FROM student_1;

SELECT * FROM student_1 AS s
INNER JOIN department_1 AS d
ON s.department_id = d.department_id;

DELETE FROM department_1
WHERE department_id = 1;


