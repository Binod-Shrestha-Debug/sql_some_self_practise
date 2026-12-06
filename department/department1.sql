CREATE TABLE Department_employeees11(
employee_id SERIAL PRIMARY KEY,
employee_name VARCHAR(255) NOT NULL,
gender VARCHAR(255),
age INT,
department VARCHAR(255),
job_title VARCHAR(255),
salary DECIMAL(10,2),
bonus DECIMAL(10,2),
experience_years INT,
employment_status VARCHAR(255)
);
SELECT * FROM Department_employeees11;
INSERT INTO Department_employeees11
(employee_name, gender, age, department, job_title, salary, bonus, experience_years, employment_status)
VALUES
('Ram Oli', 'Male', 25, 'IT', 'Software Developer', 45000.00, 5000.00, 2, 'Active'),
('Sita Rana', 'Female', 28, 'HR', 'HR Manager', 60000.00, NULL, 5, 'Active'),
('Hari KC', 'Male', NULL, 'Finance', 'Accountant', 55000.00, 6000.00, NULL, 'Active'),
('Gita Oli', 'Female', 26, NULL, 'Marketing Executive', 40000.00, 4000.00, 3, 'Active'),
('Bikash Rana', 'Male', 35, 'IT', NULL, 80000.00, 10000.00, 10, 'Active'),
('Anita KC', 'Female', 30, 'Sales', 'Sales Executive', NULL, 5000.00, 4, 'Active'),
('Ramesh Oli', 'Male', 29, 'Finance', 'Financial Analyst', 65000.00, NULL, 6, 'Active'),
('Mina Rana', 'Female', 24, 'IT', 'Junior Developer', 35000.00, 3000.00, NULL, NULL),
('Suman KC', 'Male', 40, 'HR', 'HR Director', 95000.00, 15000.00, 15, 'Active'),
('Puja Oli', 'Female', NULL, 'Marketing', NULL, 50000.00, NULL, 4, 'Inactive');

SELECT * FROM Department_employeees11;

-- Find male employees whose salary is greater than 50,000.
SELECT employee_id, gender, salary
FROM Department_employeees11
GROUP BY employee_id
HAVING gender = 'Male'
AND salary > 50000;

--  Find female employees who belong to either HR or Marketing.
SELECT  employee_id, gender, department
FROM Department_employeees11
GROUP BY employee_id
HAVING gender = 'Female'
AND department IN ('HR', 'Marketing');

--  Find employees who are Active AND have more than 3 years of experience.
SELECT employee_id, employee_name, employment_status, experience_years
FROM Department_employeees11
GROUP BY employee_id
HAVING employment_status = 'Active'
AND experience_years > 3;

-- Find employees who belong to IT OR HR AND have a salary greater than 40,000. Use parentheses to control the conditions.
SELECT employee_id, employee_name, department, salary
FROM Department_employeees11
GROUP BY employee_id
HAVING (department = 'IT' OR department = 'HR')
AND salary > 40000;

--  Count the total number of employees in each department.
SELECT department, COUNT(*) AS total_employees
FROM Department_employeees11
GROUP BY department;

--  Find the average salary of each department.
SELECT department, AVG(salary) AS average_salary
FROM Department_employeees11
GROUP BY department;

-- Find the highest salary in each department.
SELECT department, MAX(salary) AS highest_salary
FROM Department_employeees11
GROUP BY department;

-- Calculate the total salary paid to male and female employees separately.
SELECT gender, SUM(salary) AS total_salary
FROM Department_employeees11
GROUP BY gender;

--  Count employees by department and gender.
SELECT department, gender, COUNT(*) AS total_employees
FROM Department_employeees11
GROUP BY department, gender;

--  Find departments having more than 2 employees using HAVING.
SELECT department, COUNT(*) AS total_employees
FROM Department_employeees11
GROUP BY department
HAVING COUNT(*) > 2;


SELECT * FROM Department_employeees11;

-- Intermediate
 -- Find departments where the average salary is greater than 50,000.
SELECT department, AVG(salary) AS average_salary
FROM Department_employeees11
GROUP BY department
HAVING AVG(salary) > 50000;

 -- Find gender groups having more than 3 employees
SELECT gender, COUNT(*) AS total_employees
FROM Department_employeees11
GROUP BY gender
HAVING COUNT(*) > 3;

 -- Find departments where the total salary is greater than 150,000.
SELECT department, SUM(salary) AS total_salary
FROM Department_employeees11
GROUP BY department
HAVING SUM(salary) > 150000;

 -- Find active employees grouped by department, showing only departments with at least 2 active employees.
SELECT department, COUNT(*) AS total_employees
FROM Department_employeees11
GROUP BY department, employment_status
HAVING employment_status = 'Active' AND COUNT(*) >= 2;

 -- Find male employees from IT or Finance departments whose salary is greater than 50,000.
SELECT employee_id, gender, department, salary
FROM Department_employeees11
GROUP BY employee_id
HAVING gender = 'Male'
AND department IN ('IT', 'Finance') AND salary > 50000;

 -- Find departments where the average salary of female employees is greater than 40,000.
SELECT department, gender, AVG(salary) AS average_salary
FROM Department_employeees11
GROUP BY department, gender
HAVING gender = 'Female' AND AVG(salary) > 40000;
 
 -- Find departments where employees have more than 5 years of experience and the total employee count is at least 2.
SELECT department, COUNT(*) AS total_employees
FROM Department_employeees11
GROUP BY department
HAVING MIN(experience_years) > 5
AND COUNT(*) >= 2;

 -- Find the department with the highest average salary.
SELECT department, AVG(salary) AS average_salary
FROM Department_employeees11
GROUP BY department
ORDER BY average_salary; 

 -- Find the second-highest salary in the table.
SELECT salary AS second_highest_salary
FROM Department_employeees11
GROUP BY salary
HAVING salary < (SELECT MAX(salary) FROM Department_employeees11)
ORDER BY salary; 