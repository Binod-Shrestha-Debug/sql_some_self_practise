CREATE TABLE EmployeeWindow (
EmployeeID INT PRIMARY KEY,
FirstName VARCHAR(50),
Department VARCHAR(50),
Gender VARCHAR(10),
Salary INT,
Experience INT
);

SELECT * FROM EmployeeWindow;
INSERT INTO EmployeeWindow
(EmployeeID, FirstName, Department, Gender, Salary, Experience)
VALUES
(1, 'Ram', 'IT', 'Male', 60000, 3),
(2, 'Sita', 'HR', 'Female', 45000, 2),
(3, 'Shyam', 'IT', 'Male', 75000, 5),
(4, 'Gita', 'Finance', 'Female', 55000, 4),
(5, 'Hari', 'Marketing', 'Male', 40000, 1),
(6, 'Anita', 'HR', 'Female', 50000, 3),
(7, 'Amit', 'IT', 'Male', 90000, 7),
(8, 'Priya', 'Finance', 'Female', 65000, 6),
(9, 'Ramesh', 'Marketing', 'Male', 48000, 2),
(10, 'Sunita', 'IT', 'Female', 85000, 6);

SELECT *, SUM (salary) OVER () AS Total_salary
FROM EmployeeWindow;

SELECT *,SUM(Salary) OVER(PARTITION BY Department) AS Total_Salary
FROM EmployeeWindow;

SELECT *,SUM(Salary) OVER(ORDER BY Department) AS Total_Salary
FROM EmployeeWindow;

SELECT *,SUM(Salary) OVER (ORDER BY EmployeeID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS "Cumulative Sum"
FROM EmployeeWindow;

SELECT *,SUM(salary) OVER(ORDER BY salary) AS "repeated"
FROM EmployeeWindow;










