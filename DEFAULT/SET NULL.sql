CREATE TABLE department_3 (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO department_3 VALUES
(1, 'IT'),
(2, 'Management'),
(3, 'Finance'),
(4, 'Marketing');


CREATE TABLE student_3 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department_id INT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department_3(department_id)
    ON DELETE SET NULL
);

INSERT INTO student_3
VALUES
(101, 'Ram', 1),
(102, 'Shyam', 1),
(103, 'Hari', 2),
(104, 'Sita', 3),
(105, 'Gita', 4);

SELECT * FROM department_3;
SELECT * FROM student_3;

SELECT * FROM student_3 AS s
INNER JOIN department_3 AS d
ON s.department_id = d.department_id;

DELETE FROM department_3
WHERE department_id = 1;


