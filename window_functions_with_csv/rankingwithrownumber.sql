CREATE TABLE Employee_Ranking (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);*
INSERT INTO Employee_Ranking
VALUES
(1, 'Ram', 'IT', 80000),
(2, 'Shyam', 'HR', 60000),
(3, 'Hari', 'IT', 90000),
(4, 'Sita', 'Finance', 70000),
(5, 'Gita', 'HR', 60000),
(6, 'Rita', 'Finance', 50000),
(7, 'Amit', 'IT', 90000),
(8, 'Priya', 'HR', 40000);

select * from Employee_Ranking;

SELECT
  *,
ROW_NUMBER() OVER(Partition By Department ORDER BY Salary DESC) AS Row_Num,
RANK() OVER (Partition By Department ORDER BY Salary DESC) AS Salary_Rank,
DENSE_RANK() OVER(Partition By Department ORDER BY Salary DESC) AS Dense_Rank
FROM Employee_Ranking;