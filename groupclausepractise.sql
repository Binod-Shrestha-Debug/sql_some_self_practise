CREATE TABLE department_employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    age INT,
    department VARCHAR(100),
    job_title VARCHAR(100),
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    experience_years INT,
    employment_status VARCHAR(30)
);
INSERT INTO department_employees
(employee_name, gender, age, department, job_title, salary, bonus, experience_years, employment_status)
VALUES
('Ram Sharma', 'Male', 25, 'IT', 'Developer', 45000, 5000, 2, 'Active'),
('Sita Thapa', 'Female', 28, 'IT', 'Analyst', 60000, 8000, 4, 'Active'),
('Hari Gurung', 'Male', 32, 'IT', 'Manager', 90000, 12000, 8, 'Active'),
('Ramesh Karki', 'Male', 30, 'HR', 'HR Officer', 40000, 3000, 5, NULL),
('Nisha Shrestha', NULL, 29, 'HR', 'HR Manager', 70000, 10000, 7, 'Active'),
('Bikash Lama', 'Male', 24, 'HR', 'Assistant', 30000, 2000, 1, 'Active'),
('Anita Oli', 'Female', 31, 'Finance', 'Accountant', 55000, 6000, 6, 'Active'),
('Suman KC', 'Male', 35, 'Finance', 'Finance Manager', 85000, 15000, 10, 'Active'),
('Kiran Adhikari', 'Male', 28, 'Marketing', 'Marketing Officer', 42000, 4000, 3, 'Active'),
('Sarita Basnet', 'Female', 30, 'Marketing', 'Marketing Manager', 75000, 9000, 7, 'Active'),
('Dipak Tamang', 'Male', 26, 'Marketing', 'Designer', 35000, NULL, 2, 'Active'),
('Rita Gurung', NULL, 25, 'Sales', 'Sales Officer', 38000, 4000, 2, 'Active'),
('Prakash Rai', 'Male', 33, 'Sales', 'Sales Manager', 80000, 12000, NULL, 'Active'),
('Sunita KC', 'Female', 29, 'Sales', 'Sales Executive', 45000, 5000, 4, 'Inactive'),
('Amit Sharma', 'Male', NULL, 'IT', 'Developer', 55000, NULL, 3, 'Active'),
('Sushma Rai', 'Female', 27, NULL, 'HR Officer', 45000, 5000, NULL, 'Active'),
('Bikram Thapa', 'Male', 30, 'Finance', 'Accountant', NULL, 6000, 5, 'Active'),
('Anjali KC', 'Female', 26, 'Marketing', NULL, 35000, 3000, 2, 'Active');

SELECT COUNT(*)
FROM department_employees;

SELECT COUNT(salary)
FROM department_employees;

SELECT SUM(salary) 
FROM department_employees;

SELECT MIN(salary)
FROM department_employees;

SELECT MAX(salary) 
FROM department_employees;

SELECT AVG(salary) 
FROM department_employees;



select department,sum(salary) as total_salary
from department_employees
group by department;

select department,max(salary) as maximum
from department_employees
group by department;

select department,min(salary) as minimum
from department_employees
group by department;

select department,avg(salary) as average
from department_employees
group by department;

select department,count(*) as count_all
from department_employees
group by department;

select department,count(gender) as years
from department_employees
group by department;

SELECT * FROM department_employees;








