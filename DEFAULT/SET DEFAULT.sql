CREATE TABLE department_6 (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO department_6 VALUES
(1, 'IT'),
(2, 'Management'),
(3, 'Finance');

CREATE TABLE student_6 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department_id INT DEFAULT 0,

    FOREIGN KEY (department_id)
    REFERENCES department_5(department_id)
    ON DELETE SET DEFAULT
);

INSERT INTO student_6 VALUES
(101, 'Ram', 1),
(102, 'Shyam', 1),
(103, 'Hari', 2);

SELECT * FROM department_5;
SELECT * FROM student_6;

DELETE FROM department_5
WHERE department_id = 1;

