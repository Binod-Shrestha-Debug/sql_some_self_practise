CREATE TABLE department_7 (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO department_7 VALUES
(1, 'IT'),
(2, 'Management'),
(3, 'Finance');


CREATE TABLE student_7 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES department_7(department_id)
    ON DELETE NO ACTION
);

INSERT INTO student_7 VALUES
(101, 'Ram', 1),
(102, 'Shyam', 1),
(103, 'Hari', 2);

DELETE FROM department_7
WHERE department_id = 2;


SELECT * FROM department_7;
SELECT * FROM student_7;


SELECT * FROM student_7
INNER JOIN department_7
ON student_7.department_id = department_7.department_id;
