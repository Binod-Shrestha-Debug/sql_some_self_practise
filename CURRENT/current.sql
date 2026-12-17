CREATE TABLE EmployeeWindow1 (
EmployeeID INT PRIMARY KEY,
FirstName VARCHAR(50),
Department VARCHAR(50),
Gender VARCHAR(10),
Salary INT,
Experience INT
);

SELECT * FROM EmployeeWindow1;
INSERT INTO EmployeeWindow1
(EmployeeID, FirstName, Department, Gender, Salary, Experience)
VALUES
(1, 'Ram',     'IT',      'Male',   85000, 5),
(2, 'Sita',    'HR',      'Female', 55000, 3),
(3, 'Amit',    'Finance', 'Male',   70000, 4),
(4, 'Priya',   'IT',      'Female', 75000, 4),
(5, 'Hari',    'HR',      'Male',   60000, 5),
(6, 'Anita',   'Finance', 'Female', 80000, 6),
(7, 'Shyam',   'IT',      'Male',   85000, 7),
(8, 'Gita',    'Sales',   'Female', 50000, 2),
(9, 'Bikash',  'Sales',   'Male',   65000, 4),
(10, 'Nisha',  'HR',      'Female', 55000, 2),
(11, 'Ramesh', 'Finance', 'Male',   70000, 3),
(12, 'Maya',   'IT',      'Female', 95000, 8);

SELECT *, SUM(salary) OVER(ORDER BY salary ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING ) AS "PARTITION sum"
FROM EmployeeWindow1;

SELECT *, SUM(Salary) OVER (PARTITION BY Department ORDER BY Salary ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS "PARTITION SUM"
FROM EmployeeWindow1;

SELECT *, SUM(Salary) OVER (PARTITION BY Department ORDER BY Salary ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS "Current sum"
FROM EmployeeWindow1;