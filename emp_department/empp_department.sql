CREATE TABLE employee_Information2 (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender VARCHAR(10),
    salary DECIMAL(10,2)
);

INSERT INTO employee_Information2
(employee_id, employee_name, gender, salary)
VALUES
(1, 'Ram', 'Male', 30000),
(2, 'Sita', 'Female', 40000);

SELECT * FROM employee_Information2;


CREATE TABLE departmenttt3 (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    employee_id INT
);
SELECT * FROM departmenttt3;

INSERT INTO departmenttt3
(department_id, department_name, employee_id)
VALUES
(101, 'HR', 1),
(102, 'IT', 2),
(103, 'Finance', 3);



-- INNER==========================
SELECT * FROM employee_Information AS E
INNER JOIN departmenttt AS D
ON E.employee_id = D.employee_id;

-- left//////
SELECT * FROM employee_Information AS E
LEFT JOIN departmenttt1 AS D
ON E.employee_id = D.employee_id;

-- RIGHT.......
SELECT * FROM employee_Information2 AS E
RIGHT JOIN departmenttt3 AS D
ON E.employee_id = D.employee_id;

-- FULL OUTER///////////////
SELECT * FROM employee_Information2 AS E
FULL JOIN departmenttt3 AS D
ON E.employee_id = D.employee_id;