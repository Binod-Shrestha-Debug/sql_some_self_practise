CREATE TABLE Department_employeees(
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
SELECT * FROM Department_employeees;
INSERT INTO Department_employeees
(employee_name, gender, age, department, job_title, salary, bonus, experience_years, employment_status)
VALUES
('dipak oli', 'Male', 28, 'IT', 'Software Developer', 55000.00, 5000.00, 3, 'Active'),
('Priya oli', 'Female', 25, 'HR', 'HR Assistant', 35000.00, NULL, 2, 'Active'),
('Amit oli', 'Male', 32, 'Finance', 'Accountant', 60000.00, 6000.00, NULL, 'Inactive'),
('Sita bhandari', 'Female', 29, 'Marketing', 'Marketing Manager', 75000.00, 10000.00, 5, 'Active'),
('Ramesh rana', 'Male', NULL, 'IT', 'Database Administrator', 85000.00, 8000.00, 10, 'Active'),
('Anita rana', 'Female', 27, 'Sales', 'Sales Executive', NULL, 5000.00, 3, 'Active'),
('Bikash kc', 'Male', 30, 'Operations', 'Operations Manager', 70000.00, NULL, 6, 'Active'),
('Nisha oli', 'Female', 24, NULL, 'Junior Developer', 30000.00, 2000.00, 1, 'Active'),
('Suman oli', 'Male', 40, 'Finance', 'Finance Manager', 95000.00, 12000.00, 15, NULL),
('Sandhya oli', 'Female', 19, 'HR', NULL, 80000.00, 9000.00, 8, 'Inactive');

SELECT * FROM Department_employeees;

-- Coutn the total employees in each department
SELECT department, COUNT(*) AS total_employee
FROM Department_employeees
GROUP BY department;

-- Find the total salary of each department
SELECT department, SUM(salary) AS total_salary
FROM Department_employeees
GROUP BY department;

-- Calculate the average salary of each department
SELECT department, AVG(salary) AS average_salary
FROM Department_employeees
GROUP BY department;

-- find the heighest salary in each department
SELECT department, MAX(salary) AS highest_salary
FROM Department_employeees
GROUP BY department;

-- find the lowest salary in each department
SELECT department, min(salary) AS lowest_salary
FROM Department_employeees
GROUP BY department;

-- Count male and female employees in each department
SELECT department, gender, COUNT(*) AS total_employee
FROM Department_employeees
GROUP BY department, gender;

-- Calculate the total bonus of each department
SELECT department, SUM(bonus) AS total_bonus
FROM Department_employeees
GROUP BY department;

-- Find the average age of employees in each department
SELECT department, AVG(age) AS average_age
FROM Department_employeees
GROUP BY department;

-- Count employees according to their employment status
SELECT employment_status, count(*) AS total_employees
FROM Department_employeees
GROUP BY employment_status;

-- find the total experience year in each department
SELECT department, sum(experience_years) AS total_experience
FROM Department_employeees
GROUP BY department;

SELECT * FROM Department_employeees;

-- Multiple aggregate Functions
-- Display department-wise total employees, total salary and average ssalary.
SELECT department, COUNT(*) AS total_employees,
SUM(salary) AS total_salary,
AVG(salary) AS average_salary
FROM Department_employeees
GROUP BY department;

-- Display department-wise Highest salary, Lowest salary, Average salary.
SELECT department, MAX(salary) AS highest_salary,
MIN(salary) AS lowest_salary,
AVG(salary) AS average_salary
FROM Department_employeees
GROUP BY department;

-- Display department-wise Total employees, employees with available salaties,average bonus.
SELECT department, COUNT(*) AS total_employees,
COUNT(salary) AS employees_with_available_salaries,
AVG(bonus) AS average_bonus
FROM Department_employeees
GROUP BY department;

-- Find the numer of employees, total salary and average salary for each gender.
SELECT gender, COUNT(*) AS total_employees,
SUM(salary) AS total_salary,
AVG(salary) AS average_salary
FROM Department_employeees
GROUP BY gender;

-- Display departmrnt-wise employee count,maximum salary,minimum salary and total bonus.
SELECT department, COUNT(*) AS total_employees,
MAX(salary) AS maximum_salary,
MIN(salary) AS minimum_salary,
SUM(bonus) AS total_bonus
FROM Department_employeees
GROUP BY department;





