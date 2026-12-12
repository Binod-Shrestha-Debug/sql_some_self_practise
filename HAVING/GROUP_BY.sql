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

-- Part 1: GROUP BY Questions
-- 1. Display the total number of employees in each department.
SELECT department, COUNT(*) AS total_employees
FROM Workers_details
GROUP BY department;

-- 2. Find the average salary of each department.
SELECT department, AVG(salary) AS average_salary
FROM Workers_details
GROUP BY department;

-- 3. Calculate the total salary paid by each department.
SELECT department, SUM(salary) AS total_salary
FROM Workers_details
GROUP BY department;

-- 4. Count male and female employees in each department.
SELECT department, gender, COUNT(*) AS total_employees
FROM Workers_details
GROUP BY department, gender;

-- 5. Find the maximum salary in each department.
SELECT department, MAX(salary) AS maximum_salary
FROM Workers_details
GROUP BY department;

-- 6. Find the minimum salary in each department.
SELECT department, MIN(salary) AS minimum_salary
FROM Workers_details
GROUP BY department;

-- 7. Count employees according to their employment status.
SELECT worker_status, COUNT(*) AS total_workers
FROM Workers_details
GROUP BY worker_status;

-- 8. Calculate the average bonus for each department.
SELECT department, AVG(bonus) AS average_bonus
FROM Workers_details
GROUP BY department;

-- 9. Count employees according to gender.
SELECT gender, COUNT(*) AS total_employees
FROM Workers_details
GROUP BY gender;

-- 10. Display the total number of employees in each department and gender.
SELECT department, gender, COUNT(*) AS total_employees
FROM Workers_details
GROUP BY department, gender;





