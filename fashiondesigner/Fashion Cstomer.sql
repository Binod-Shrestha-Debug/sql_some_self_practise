CREATE TABLE Customers(
record_id INT PRIMARY KEY,
customer_name VARCHAR(255) NOT NULL,
customer_gender VARCHAR(255),
customer_email VARCHAR(255) UNIQUE,
customer_phone VARCHAR(255),
customer_address TEXT,
customer_city VARCHAR(255),
designer_name VARCHAR(255),
designer_gender VARCHAR(255),
designer_email VARCHAR(255),
designer_phone VARCHAR(255),
specialization VARCHAR(255),
experience_years INT,
designer_salary DECIMAL(10,2),
design_name VARCHAR(255),
clothing_category VARCHAR(255),
clothing_type VARCHAR(255),
fabric_type VARCHAR(255),
color VARCHAR(255),
size VARCHAR(255),
design_price DECIMAL(10,2),
discount DECIMAL(5,2),
chest DECIMAL(5,2),
waist DECIMAL(5,2),
hip DECIMAL(5,2),
shoulder DECIMAL(5,2),
sleeve_length DECIMAL(5,2),
dress_length DECIMAL(5,2),
order_date DATE,
delivery_date DATE,
quantity INT,
payment_method VARCHAR(255),
registration_date DATE DEFAULT CURRENT_DATE,
customer_status VARCHAR(255) DEFAULT 'Active'
);
SELECT * FROM Customers;
INSERT INTO Customers ( record_id, customer_name, customer_gender, customer_email, customer_phone, customer_address, customer_city, designer_name, designer_gender, designer_email, designer_phone, specialization, experience_years, designer_salary, design_name, clothing_category,  clothing_type, fabric_type, color, size, design_price,  discount, chest, waist, hip, shoulder, sleeve_length,  dress_length, order_date, delivery_date, quantity,  payment_method)
VALUES
(1, 'sandhya oli', 'Female', 'sandhya@gmail.com', '9801111111', 'Baneshwor', 'Kathmandu', 'Sita Toli', 'Female', 'sita@gmail.com', '9802222222', 'Wedding Wear', 5, 45000.00, 'Royal Sherwani', 'Traditional', 'Sherwani', 'Silk', 'Black', 'XL', 25000.00, 10.00, 40.00, 34.00, 40.00, 18.00, 25.00, 42.00, '2026-12-01', '2026-12-15', 1, 'Cash'),
(2, 'Sita oli', 'Female', 'sita@gmail.com', '9803333333', 'Lalitpur', 'Lalitpur', 'Maya kc', 'Female', 'maya@gmail.com', '9804444444', 'Bridal Wear', 8, 60000.00, 'Bridal Lehenga', 'Traditional', 'Lehenga', 'Velvet', 'Red', 'M', 55000.00, 5.00, 36.00, 28.00, 38.00, 15.00, 22.00, 45.00, '2026-12-02', '2026-12-20', 1, 'Online'),
(3, 'prakriti oli', 'Female', 'prakriti@gmail.com', '9805555555', 'Pokhara', 'Pokhara', 'Ramesh oli', 'Male', 'ramesh@gmail.com', '9806666666', 'Formal Wear', 4, 35000.00, 'Classic Suit', 'Formal', 'Suit', 'Cotton', 'Navy Blue', 'L', 18000.00, 8.00, 42.00, 36.00, 42.00, 19.00, 24.00, 40.00, '2026-12-03', '2026-12-18', 2, 'Card'),
(4, 'nisana oli', 'Female', 'nisana@gmail.com', '9807777777', 'Chabahil', 'Kathmandu', 'Nisha oli', 'Female', 'nisha@gmail.com', '9808888888', 'Casual Wear', 3, 30000.00, 'Floral Kurti', 'Casual', 'Kurti', 'Cotton', 'Pink', 'S', 3500.00, 5.00, 32.00, 26.00, 35.00, 14.00, 18.00, 38.00, '2026-12-04', '2026-12-12', 2, 'Cash'),
(5, 'Sujita Adhikari', 'Female', 'sujita@gmail.com', '9809999999', 'Butwal', 'Butwal', 'Bikash KC', 'Male', 'bikash@gmail.com', '9811111111', 'Traditional Wear', 6, 40000.00, 'Daura Suruwal', 'Traditional', 'Daura Suruwal', 'Dhaka', 'White', 'L', 12000.00, 10.00, 40.00, 34.00, 40.00, 18.00, 23.00, 42.00, '2026-12-05', '2026-12-17', 1, 'Online'),
(6, 'Pooja oli', 'Female', 'pooja@gmail.com', '9812222222', 'Bhaktapur', 'Bhaktapur', 'Rita Shahi', 'Female', 'rita@gmail.com', '9813333333', 'Party Wear', 7, 50000.00, 'Elegant Gown', 'Western', 'Gown', 'Georgette', 'Blue', 'M', 22000.00, 7.00, 35.00, 27.00, 37.00, 15.00, 24.00, 55.00, '2026-12-06', '2026-12-22', 1, 'Card'),
(7, 'Amit oli', 'Male', 'amit@gmail.com', '9814444444', 'Dharan', 'Dharan', 'Suresh oli', 'Male', 'suresh@gmail.com', '9815555555', 'Casual Wear', 2, 28000.00, 'Casual Shirt', 'Casual', 'Shirt', 'Linen', 'Green', 'M', 2500.00, 5.00, 38.00, 32.00, 38.00, 17.00, 24.00, 30.00, '2026-12-07', '2026-12-14', 3, 'Cash');


-- Display only customer names and phone numbers.
SELECT customer_name, customer_phone
FROM Customers;

 -- Display designer names and their salaries.
SELECT designer_name, designer_salary
FROM Customers;

-- Display all unique customer cities.
SELECT DISTINCT customer_city
FROM Customers;

-- Display all unique clothing categories
SELECT DISTINCT clothing_category
FROM Customers;

 -- Display all unique fabric types.
SELECT DISTINCT fabric_type
FROM Customers;

-- Find customers who live in Kathmandu.
SELECT *FROM Customers
WHERE customer_city = 'Kathmandu';

-- Find designers whose specialization is Bridal Wear.
SELECT *FROM Customers
WHERE specialization = 'Bridal Wear';

-- Display all customers whose gender is Female.
SELECT *FROM Customers
WHERE customer_gender = 'Female';

-- Find clothing designs with a price greater than NPR 20,000
SELECT design_name, design_price FROM Customers
WHERE design_price > 20000;

-- Find customers whose payment status is card.
SELECT *FROM Customers
WHERE payment_method = 'card';

-- Display designers with more than 5 years of experience.
SELECT designer_name, experience_years FROM Customers
WHERE experience_years > 5;

-- Find customers registered after January 1, 2026.
SELECT *FROM Customers
WHERE registration_date > '2026-01-01';

Display designs available in Black color.
SELECT design_name, color FROM Customers
WHERE color = 'Black';


SELECT * FROM Customers;


-- Beginner to Intermediate
--  Find customers from Kathmandu or Pokhara.
SELECT * FROM Customers
WHERE customer_city = 'Kathmandu'
OR customer_city = 'Pokhara';

--  Find customers who are not from Kathmandu.
SELECT *FROM Customers
WHERE customer_city != 'Kathmandu';

-- Find designers with salaries between NPR 30,000 and NPR 60,000.
SELECT designer_name, designer_salary FROM Customers
WHERE designer_salary BETWEEN 30000 AND 60000;

--  Find clothing designs with prices between NPR 10,000 and NPR 50,000.
SELECT design_name, design_price FROM Customers
WHERE design_price BETWEEN 10000 AND 50000;

--  Find customers whose city is not Kathmandu or Pokhara.
SELECT * FROM Customers
WHERE customer_city NOT IN ('Kathmandu', 'Pokhara');

--  Find designers whose experience is not between 2 and 5 years.
SELECT designer_name, experience_years FROM Customers
WHERE experience_years NOT BETWEEN 2 AND 5;

--  Find orders with quantity greater than or equal to 2.
SELECT * FROM Customers
WHERE quantity >=2;

--  Find designs where discount is greater than 5%.
SELECT design_name, discount FROM Customers
WHERE discount >5;

--  Find customers whose gender is Male and city is Kathmandu.
SELECT * FROM Customers
WHERE customer_gender = 'Female'
AND customer_city = 'Kathmandu';

--  Find customers whose gender is Female or city is Pokhara.
SELECT *FROM Customers
WHERE customer_gender = 'Female'
OR customer_city = 'Pokhara';

--  Find designs that are neither Casual nor Formal.
SELECT *FROM Customers
WHERE clothing_category NOT IN ('Casual', 'Formal');

--  Find designers with salary greater than NPR 40,000 and experience greater than 3 years.
SELECT designer_name, designer_salary, experience_years FROM Customers
WHERE designer_salary > 40000
AND experience_years > 3;

--  Find designs where price is below NPR 20,000 or discount is above 10%.
SELECT design_name, design_price, discount FROM Customers
WHERE design_price < 20000
OR discount > 10;

--  Find customers whose city is in Kathmandu, Lalitpur, or Bhaktapur.
SELECT * FROM Customers
WHERE customer_city IN ('Kathmandu', 'Lalitpur', 'Bhaktapur');


SELECT * FROM Customers;


-- Intermediate
--  Find customer names starting with S.
SELECT customer_name FROM Customers
WHERE customer_name LIKE 's%';

--  Find customer names ending with a.
SELECT customer_name FROM Customers
WHERE customer_name LIKE '%a';

--  Find customer names containing the letter 'i'.
SELECT customer_name FROM Customers
WHERE customer_name LIKE '%i%';

--  Find designer names starting with P.
SELECT designer_name FROM Customers
WHERE designer_name LIKE 'P%';

--  Find customer emails ending with gmail.com.
SELECT customer_name, customer_email FROM Customers
WHERE customer_email LIKE '%gmail.com';

-- Find designers whose specialization contains the word 'Wear'.
SELECT designer_name, specialization FROM Customers
WHERE specialization LIKE '%Wear%';

-- Find clothing designs whose names contain 'Royal'.
SELECT design_name FROM Customers
WHERE design_name LIKE '%Royal%';

-- Find customers whose names do not start with A.
SELECT customer_name FROM Customers
WHERE customer_name NOT LIKE 'A%';

-- Find customers whose email is NULL.
SELECT * FROM Customers
WHERE customer_email IS NULL;

-- Find customers whose phone number is not NULL.
SELECT customer_name, customer_phone FROM Customers
WHERE customer_phone IS NOT NULL;

--  Find designs whose fabric type is NULL.
SELECT design_name, fabric_type FROM Customers
WHERE fabric_type IS NULL;

--  Find designers whose salary is not NULL.
SELECT designer_name, designer_salary FROM Customers
WHERE designer_salary IS NOT NULL;

--  Find customers whose city is not NULL.
SELECT customer_name, customer_city FROM Customers
WHERE customer_city IS NOT NULL;

--  Find designers whose specialization is in Bridal Wear, Menswear, or Casual Wear.
SELECT designer_name, specialization FROM Customers
WHERE specialization IN ( 'Bridal Wear', 'Menswear', 'Casual Wear');

--  Find clothing designs whose color is not Red, Black, or White.
SELECT design_name, color FROM Customers
WHERE color NOT IN ('Red', 'Black', 'White');

-- Intermediate
--  Count the total number of customers.
SELECT COUNT(*)FROM Customers;

--  Calculate the total designer salary.
SELECT SUM(designer_salary) FROM Customers;

-- Calculate the average designer salary.
SELECT AVG(designer_salary) FROM Customers;

--  Find the highest designer salary.
SELECT MAX(designer_salary) AS highest_salary
FROM Customers;

--  Find the lowest designer salary.
SELECT MIN(designer_salary) AS lowest_salary
FROM Customers;

-- Find the maximum clothing design price.
SELECT MAX(design_price) AS maximum_price
FROM Customers;

--  Find the minimum clothing design price.
SELECT MIN(design_price) AS minimum_price
FROM Customers;

-- Calculate the average clothing design price.
SELECT AVG(design_price) AS average_price
FROM Customers;

-- Calculate the total order amount.
SELECT SUM(design_price * quantity) AS total_order_amount
FROM Customers;

--  Find the maximum order quantity.
SELECT MAX(quantity) AS maximum_quantity
FROM Customers;

--  Find the minimum order quantity.
SELECT MIN(quantity) AS minimum_quantity
FROM Customers;

--  Count how many customers have an email address.
SELECT COUNT(customer_email) AS customers_with_email
FROM Customers;










































