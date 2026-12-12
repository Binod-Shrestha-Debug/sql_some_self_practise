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

-- Part 2: HAVING Questions
-- 11. Display departments having more than 2 employees.
SELECT department, COUNT(*) AS total_employees
FROM Workers_details
GROUP BY department
HAVING COUNT(*) > 2;

-- 12. Find departments where the average salary is greater than 50,000.
SELECT department, AVG(salary) AS average_salary
FROM Workers_details
GROUP BY department
HAVING AVG(salary) > 50000;

-- 13. Display departments where total salary is greater than 100,000.
SELECT department, SUM(salary) AS total_salary
FROM Workers_details
GROUP BY department
HAVING SUM(salary) > 100000;

-- 14. Find departments having at least 2 employees.
SELECT department, COUNT(*) AS total_employees
FROM Workers_details
GROUP BY department
HAVING COUNT(*) >= 2;

-- 15. Display departments where maximum salary is greater than 60,000.
SELECT department, MAX(salary) AS maximum_salary
FROM Workers_details
GROUP BY department
HAVING MAX(salary) > 60000;

-- 16. Find departments where minimum salary is less than 40,000.
SELECT department, MIN(salary) AS minimum_salary
FROM Workers_details
GROUP BY department
HAVING MIN(salary) < 40000;

-- 17. Display genders having more than 2 employees.
SELECT gender, COUNT(*) AS total_employees
FROM Workers_details
GROUP BY gender
HAVING COUNT(*) > 2;

-- 18. Find departments where average bonus is greater than 5,000.
SELECT department, AVG(bonus) AS average_bonus
FROM Workers_details
GROUP BY department
HAVING AVG(bonus) > 5000;

-- 19. Display departments where employee count is equal to 2.
SELECT department, COUNT(*) AS total_employees
FROM Workers_details
GROUP BY department
HAVING COUNT(*) = 2;

-- 20. Find departments where total bonus is greater than 10,000.
SELECT department, SUM(bonus) AS total_bonus
FROM Workers_details
GROUP BY department
HAVING SUM(bonus) > 10000;



