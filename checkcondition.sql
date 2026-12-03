CREATE TABLE Condition_details8 (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255),
    gender VARCHAR(255) CHECK (gender IN ('Male', 'Female', 'Other')),
    age INT ,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(255),
    address TEXT,
    faculty VARCHAR(255),
    course VARCHAR(255),
    semester INT,
    gpa DECIMAL(3,2),
    admission_date DATE,
    is_active BOOLEAN,
    salary DECIMAL(10,2)
);

INSERT INTO Condition_details8
(first_name, last_name, gender, age, email, phone, address,
 faculty, course, semester, gpa, admission_date, is_active, salary)
VALUES
('Rajesh', 'Karki', 'Transender', 24, 'rajesh@gmail.com', '9810000012',
 'Bhaktapur', 'BCA', 'Computer Application', 10, 3.75, '2023-08-15', TRUE, 42000),

('Mina', 'Gurung', 'Female', 21, 'mina@gmail.com', '9810000013',
 'Biratnagar', 'BBA', 'Business Administration', 3, 3.25, '2024-02-12', TRUE, 26000),

('Suresh', 'Adhikari', 'Male', 27, 'suresh@gmail.com', '9810000014',
 'Bharatpur', 'BIM', 'Information Management', 9, 3.50, '2021-08-20', FALSE, 50000),

('Rita', 'Basnet', 'Female', 23, 'rita@gmail.com', '9810000015',
 'Butwal', 'BBS', 'Business Studies', 6, 5.00, '2022-09-10', TRUE, 31000),

('Amit', 'Rai', 'Male', 15, 'amit@gmail.com', '9810000016',
 'Ilam', 'BCA', 'Computer Application', 2, 3.90, '2025-01-15', TRUE, 23000),

('Priti', 'Maharjan', 'Female', 14, 'priti@gmail.com', '9810000017',
 'Patan', 'BBA', 'Business Administration', 4, 3.80, '2023-03-18', TRUE, 35000),

('Bikash', 'Tamang', 'Male', 25, 'bikash@gmail.com', '9810000018',
 'Nuwakot', 'BIM', 'Information Management', 5, 2.90, '2022-08-22', FALSE, 39000),

('Sarita', 'KC', 'Female', 19, 'sarita@gmail.com', '9810000019',
 'Gorkha', 'BCA', 'Computer Application', 1, 3.60, '2025-08-10', TRUE, 20000),

('Nabin', 'Joshi', 'Male', 26, 'nabin@gmail.com', '9810000020',
 'Dhangadhi', 'BBS', 'Business Studies', 8, 3.10, '2021-02-14', TRUE, 47000),

('Asmita', 'Thapa', 'Female', 24, 'asmita@gmail.com', '9810000021',
 'Hetauda', 'BBA', 'Business Administration', 6, 3.95, '2022-08-25', TRUE, 44000);