CREATE TABLE Stores(
store_id SERIAL PRIMARY KEY,
store_name VARCHAR(255) NOT NULL,
store_type VARCHAR(255),
owner_name VARCHAR(255),
registration_number VARCHAR(255) UNIQUE,
email VARCHAR(255) UNIQUE,
phone VARCHAR(255),
country VARCHAR(255),
state VARCHAR(255),
city VARCHAR(255),
street_address TEXT,
postal_code INT,
opening_time TIME,
closing_time TIME,
established_date DATE,
total_employees INT,
Salary DECIMAL(10,2),
branch_name VARCHAR(255),
description TEXT,
branch_manager VARCHAR(255),
job_title VARCHAR(255),
hire_date DATE,
attendance_id INT,
check_in TIME,
check_out TIME,
remarks TEXT,
allowance DECIMAL(10,2),
bonus DECIMAL(10,2),
basic_salary DECIMAL(10,2),
deduction DECIMAL(10,2),
payment_date DATE,
product_name VARCHAR(255),
brand_name VARCHAR(255),
unit VARCHAR(255),
purchase_price DECIMAL(10,2),
selling_price DECIMAL(10,2),
tax_percentage DECIMAL(10,2),
manufacture_date DATE,
expiry_date DATE,
minimum_stock INT,
maximum_stock INT,
total_amount DECIMAL(10,2),
quantity INT,
unit_price DECIMAL(10,2),
total_price DECIMAL(10,2),
membership_type VARCHAR(255),
sale_date DATE,
sub_total DECIMAL(10,2),
discount DECIMAL(10,2),
payment_status VARCHAR(255),
payment_method VARCHAR(255),
return_quantity INT,
return_amount DECIMAL(10,2),
rating INT,
review_comment TEXT,
feedback_comment TEXT,
feedback_date DATE,
is_aactive BOOLEAN
);
SELECT * FROM Stores;
INSERT INTO Stores(store_name, store_type, owner_name, registration_number, email, phone, country, state, city, street_address,postal_code, opening_time, closing_time, established_date, total_employees, Salary, branch_name, description, branch_manager, job_title, hire_date, attendance_id, check_in, check_out, remarks, allowance, bonus, basic_salary, deduction, payment_date, product_name, brand_name, unit, purchase_price, selling_price, tax_percentage, manufacture_date, expiry_date, minimum_stock, maximum_stock, total_amount, quantity, unit_price, total_price, membership_type, sale_date, sub_total, discount, payment_status, payment_method, return_quantity, return_amount, rating, review_comment, feedback_comment, feedback_date, is_aactive)
VALUES 
('Big Mart', 'Supermarket', 'Binod Shrestha', 'REG001', 'bigmart@gmail.com', '9841000001', 'Nepal', 'Bagmati', 'Kathmandu', 'New Road', 44600, '07:00:00', '21:00:00', '2015-05-10', 35, 45000.00, 'New Road Branch', 'Retail supermarket selling daily essentials', 'nisana oli', 'Store Manager', '2020-01-15', 101, '09:00:00', '18:00:00', 'Present', 5000.00, 3000.00, 35000.00, 2000.00, '2026-11-30', 'Basmati Rice', 'India Gate', 'KG', 150.00, 180.00, 13.00, '2026-01-01', '2027-01-01', 50, 500, 9000.00, 50, 180.00, 9000.00, 'Gold', '2026-11-25', 9000.00, 500.00, 'Paid', 'Cash', 0, 0.00, 5, 'Good quality rice', 'Excellent shopping experience', '2026-11-25', TRUE),
('City Department Store', 'Department Store', 'ravi upreti', 'REG002', 'citystore@gmail.com', '9841000002', 'Nepal', 'Bagmati', 'Kathmandu', 'Baneshwor', 44601, '08:00:00', '20:00:00', '2018-03-15', 25, 40000.00, 'Baneshwor Branch', 'Clothing and household products store', 'sunita oli', 'Branch Manager', '2021-02-10', 102, '08:30:00', '17:30:00', 'Present', 4000.00, 2500.00, 30000.00, 1500.00, '2026-11-30', 'Cotton Shirt', 'Levis', 'PCS', 800.00, 1200.00, 13.00, '2026-02-01', '2029-02-01', 20, 200, 6000.00, 5, 1200.00, 6000.00, 'Silver', '2026-11-26', 6000.00, 0.00, 'Paid', 'Card', 0, 0.00, 4, 'Comfortable shirt', 'Good customer service', '2026-11-26', TRUE),
('Fresh Mart', 'Grocery Store', 'Sita oli', 'REG003', 'freshmart@gmail.com', '9841000003', 'Nepal', 'Bagmati', 'Lalitpur', 'Jawalakhel', 44700, '06:30:00', '21:30:00', '2019-06-20', 18, 32000.00, 'Jawalakhel Branch', 'Fresh vegetables and grocery products', 'prakriti oli', 'Supervisor', '2022-03-01', 103, '07:00:00', '16:00:00', 'Present', 3000.00, 2000.00, 25000.00, 1000.00, '2026-11-30', 'Cooking Oil', 'Fortune', 'LITRE', 200.00, 250.00, 13.00, '2026-05-01', '2027-05-01', 30, 300, 2500.00, 10, 250.00, 2500.00, 'Regular', '2026-11-27', 2500.00, 100.00, 'Paid', 'QR', 1, 250.00, 5, 'Good product', 'Affordable prices', '2026-11-27', TRUE),
('Smart Electronics', 'Electronics Store', 'Aruna oli', 'REG004', 'smart@gmail.com', '9841000004', 'Nepal', 'Bagmati', 'Kathmandu', 'Putalisadak', 44605, '09:00:00', '20:00:00', '2017-08-12', 20, 50000.00, 'Putalisadak Branch', 'Electronics and mobile accessories', 'radha Shahi', 'Store Manager', '2020-05-10', 104, '09:00:00', '18:00:00', 'Present', 6000.00, 4000.00, 40000.00, 2000.00, '2026-11-30', 'Wireless Headphones', 'Sony', 'PCS', 2500.00, 3500.00, 13.00, '2026-03-01', '2029-03-01', 10, 100, 7000.00, 2, 3500.00, 7000.00, 'Gold', '2026-11-28', 7000.00, 0.00, 'Paid', 'Online', 0, 0.00, 5, 'Excellent sound quality', 'Highly recommended', '2026-11-28', TRUE),
('Fashion Hub', 'Clothing Store', 'Prakash Oli', 'REG005', 'fashionhub@gmail.com', '9841000005', 'Nepal', 'Bagmati', 'Kathmandu', 'Thamel', 44600, '10:00:00', '21:00:00', '2020-01-10', 15, 35000.00, 'Thamel Branch', 'Fashion clothing and accessories', 'sandhya oli', 'Branch Manager', '2022-06-15', 105, '10:00:00', '19:00:00', 'Present', 3500.00, 2000.00, 28000.00, 1500.00, '2026-11-30', 'Denim Jeans', 'Wrangler', 'PCS', 1200.00, 1800.00, 13.00, '2026-01-01', '2029-01-01', 15, 150, 5400.00, 3, 1800.00, 5400.00, 'Silver', '2026-11-28', 5400.00, 200.00, 'Paid', 'Cash', 0, 0.00, 4, 'Nice fitting', 'Good collection', '2026-11-28', TRUE);

SELECT * FROM Stores;

ALTER TABLE Stores
RENAME COLUMN email TO gmail;

DELETE FROM Stores
WHERE store_id = 5;

ALTER TABLE Stores
DROP COLUMN owner_name;

SELECT MAX (salary) FROM Stores;
SELECT MIN (salary) FROM Stores;
SELECT SUM (salary) FROM Stores;
SELECT AVG (salary) FROM Stores;
SELECT COUNT (salary) FROM Stores;
SELECT COUNT (*) FROM Stores;

UPDATE Stores
SET street_address = 'Ghorahi'
WHERE store_id = 2;

SELECT * FROM Stores ORDER BY store_id ASC;

ALTER TABLE Stores
ALTER COLUMN country SET NOT NULL;

ALTER TABLE Stores
ALTER COLUMN rating
TYPE SMALLINT
USING rating:: SMALLINT;

ALTER TABLE Stores
ALTER COLUMN return_quantity
TYPE BIGINT
USING return_quantity:: BIGINT;






