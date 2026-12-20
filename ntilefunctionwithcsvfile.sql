CREATE TABLE Employee_Salary (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);
INSERT INTO Employee_Salary VALUES
(1, 'Ram', 'IT', 80000),
(2, 'Shyam', 'IT', 60000),
(3, 'Hari', 'IT', 50000),
(4, 'Sita', 'HR', 70000),
(5, 'Gita', 'HR', 55000),
(6, 'Rita', 'HR', 45000),
(7, 'Mohan', 'Sales', 90000),
(8, 'Sohan', 'Sales', 65000),
(9, 'Rohan', 'Sales', 40000),
(10, 'Nabin', 'IT', 30000),
(11,'Binod','Sales',30000);

SELECT * FROM Employee_Salary;

SELECT*,
NTILE(3) OVER(ORDER BY Department) AS Salary_check
FROM Employee_Salary;

SELECT
   *,
    NTILE(2) OVER(
        PARTITION BY Department
        ORDER BY Salary DESC
    ) AS Salary_Group
FROM Employee_Salary;

