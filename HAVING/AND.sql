CREATE TABLE Workers_details (
worker_id INT PRIMARY KEY,
worker_name VARCHAR(50),
gender VARCHAR(10),
department VARCHAR(50),
salary DECIMAL(10,2),
bonus DECIMAL(10,2),
worker_status VARCHAR(20)
);

SELECT * FROM Workers_details;
INSERT INTO Workers_details
(worker_id, worker_name, gender, department, salary, bonus, worker_status)
VALUES
(1, 'Ram Sharma', 'Male', 'IT', 55000.00, 5000.00, 'Active'),
(2, 'Sita Thapa', 'Female', 'HR', 35000.00, 3000.00, 'Active'),
(3, 'Hari Karki', 'Male', 'Finance', 60000.00, 6000.00, 'Active'),
(4, 'Gita Sharma', 'Female', 'Marketing', 75000.00, 10000.00, 'Active'),
(5, 'Shyam Oli', 'Male', 'IT', 85000.00, 8000.00, 'Active'),
(6, 'Anita Rana', 'Female', 'Sales', 45000.00, 5000.00, 'Inactive'),
(7, 'Ramesh Thapa', 'Male', 'HR', 40000.00, NULL, 'Active'),
(8, 'Priya Karki', 'Female', 'Finance', 65000.00, 7000.00, 'Active'),
(9, 'Amit Sharma', 'Male', 'Marketing', 50000.00, 4000.00, 'Inactive'),
(10, 'Nisha Oli', 'Female', 'IT', 70000.00, 9000.00, 'Active');

-- 3: GROUP BY + HAVING + AND / OR
-- 21. Find departments where employee count is greater than 2 AND average salary is greater than 40,000.
SELECT department,COUNT(*) AS total_employees,
AVG(salary) AS average_salary
FROM Workers_details
GROUP BY department
HAVING COUNT(*) > 2
AND AVG(salary) > 40000;

-- 22. Display departments where employee count is greaterthan 2 OR average salary is greater than 60,000.
SELECT department,COUNT(*) AS total_employees,
AVG(salary) AS average_salary
FROM Workers_details
GROUP BY department
HAVING COUNT(*) > 2
OR AVG(salary) > 60000;

-- 23. Find departments where maximum salary is greater than 60,000 AND minimum salary is less than 50,000.
SELECT department,MAX(salary) AS maximum_salary,
MIN(salary) AS minimum_salary
FROM Workers_details
GROUP BY department
HAVING MAX(salary) > 70000
AND MIN(salary) < 60000;

-- 24. Display departments where total salary is greaterthan 100,000 AND employee count is at least 2.
SELECT department,SUM(salary) AS total_salary,
COUNT(*) AS total_employees
FROM Workers_details
GROUP BY department
HAVING SUM(salary) > 100000
AND COUNT(*) >= 2;

-- 25. Find departments where average salary is greaterthan 50,000 OR total bonus is greater than 15,000.
SELECT department,AVG(salary) AS average_salary,
SUM(bonus) AS total_bonus
FROM Workers_details
GROUP BY department
HAVING AVG(salary) > 50000
OR SUM(bonus) > 15000;

-- 26. Display gender groups where employee count is greater than 2 AND average salary is greater than 40,000.
SELECT gender,COUNT(*) AS total_employees,
AVG(salary) AS average_salary
FROM Workers_details
GROUP BY gender
HAVING COUNT(*) > 2
AND AVG(salary) > 40000;

-- 27. Find departments having more than 1 employee AND maximum salary greater than 50,000.
SELECT department, COUNT(*) AS total_employees,
MAX(salary) AS maximum_salary
FROM Workers_details
GROUP BY department
HAVING COUNT(*) > 1
AND MAX(salary) > 50000;

-- 28. Display departments where average salary is greaterthan 45,000 OR employee count is equal to 1.
SELECT department,AVG(salary) AS average_salary,
COUNT(*) AS total_employees
FROM Workers_details
GROUP BY department
HAVING AVG(salary) > 45000
OR COUNT(*) = 1;
-- 29. Find departments where total salary is greater than100,000 AND average bonus is greater than 5,000.
SELECT department,SUM(salary) AS total_salary,
AVG(bonus) AS average_bonus
FROM Workers_details
GROUP BY department
HAVING SUM(salary) > 100000
AND AVG(bonus) > 5000;

-- 30. Display departments where employee count is greater than 2 OR maximum salary is greater than 70,000.
SELECT department,COUNT(*) AS total_employees,
MAX(salary) AS maximum_salary
FROM Workers_details
GROUP BY department
HAVING COUNT(*) > 2
OR MAX(salary) > 70000;


