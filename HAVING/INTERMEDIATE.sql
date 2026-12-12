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


-- Part 4: Intermediate Challenges
-- 31. Find departments having the same number of male and female employees.
SELECT department,
SUM(CASE WHEN gender = 'Male' THEN 1 ELSE 0 END) AS male_count,
SUM(CASE WHEN gender = 'Female' THEN 1 ELSE 0 END) AS female_count
FROM Workers_details
GROUP BY department
HAVING SUM(CASE WHEN gender = 'Male' THEN 1 ELSE 0 END)
=
SUM(CASE WHEN gender = 'Female' THEN 1 ELSE 0 END);

-- 32. Display departments where the difference between maximum and minimum salary is greater than 20,000.
SELECT department,MAX(salary) AS maximum_salary,
MIN(salary) AS minimum_salary,
MAX(salary) - MIN(salary) AS salary_difference
FROM Workers_details
GROUP BY department
HAVING MAX(salary) - MIN(salary) > 20000;

-- 33. Find departments where average salary is between 40,000 and 60,000 using HAVING.
SELECT department, AVG(salary) AS average_salary
FROM Workers_details
GROUP BY department
HAVING AVG(salary) BETWEEN 40000 AND 60000;

-- 34. Display departments having more than 2 employees and total salary above 150,000.
SELECT department,COUNT(*) AS total_employees,
SUM(salary) AS total_salary
FROM Workers_details
GROUP BY department
HAVING COUNT(*) > 2
AND SUM(salary) > 150000;

-- 35. Find gender groups where average salary is greater than 45,000 and maximum salary is greater than 60,000. ALSO SOLVE THIS
SELECT gender,AVG(salary) AS average_salary,
MAX(salary) AS maximum_salary
FROM Workers_details
GROUP BY gender
HAVING AVG(salary) > 45000
AND MAX(salary) > 60000;
