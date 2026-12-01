CREATE TABLE Mass_Media (
organization_id INT PRIMARY KEY,
organization_Name VARCHAR(255) NOT NULL,
organization_type VARCHAR(255),
organization_country VARCHAR(255),
Address VARCHAR(255),
Contact_number VARCHAR(255),
Province VARCHAR(255),
district VARCHAR(255),
city VARCHAR(255),
EMAIL VARCHAR(255),
website VARCHAR(255),
established_date DATE,
owner_name VARCHAR(255),
organization_status VARCHAR(255) DEFAULT 'active',
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
department_id INT,
department_Name VARCHAR(255),
department_HEAD VARCHAR(255),
Description TEXT,
Salary DECIMAL(10,2),
Joining_date DATE,
Employment_TYPE VARCHAR(255),
employee_status VARCHAR(255) DEFAULT 'active',
specialization VARCHAR(255),
Qualification VARCHAR(255),
Experience_years INT DEFAULT 0,
Press_card_number VARCHAR(255),
Slug VARCHAR(255),
Content TEXT,
Summary TEXT,
Language VARCHAR(255),
Featured_image TEXT,
Source_name VARCHAR(255),
Publication_date DATE
);
SELECT * FROM Mass_Media;

INSERT INTO Mass_Media (organization_id,organization_Name,organization_type,organization_country,Address,Contact_number,Province,district,city,EMAIL,website,established_date,owner_name,organization_status,department_id,department_Name,department_HEAD,Description,Salary,Joining_date,Employment_TYPE,employee_status,specialization,Qualification,Experience_years,Press_card_number,Slug,Content,Summary,Language,Featured_image,Source_name,Publication_date)
VALUES
(101, 'Kantipur Media Group', 'Newspaper', 'Nepal', 'Ranibari, Kathmandu', '9762637995', 'Bagmati', 'Kathmandu', 'Kathmandu', 'info@kantipurmedia.com', 'https://www.example.com', '1993-02-18', 'binod shrestha', 'active', 101, 'News Department', 'aruna oli', 'Leading media organization in Nepal', 75000.00, '2020-01-15', 'Full-Time', 'active', 'Political Journalism', 'Masters in Journalism', 8, 'PMC-1001', 'nepal-politics-news', 'Latest political news and updates from Nepal', 'Political news coverage', 'Nepali', 'politics.jpg', 'Kantipur News', '2026-11-20'),
(102, 'The Kathmandu Post', 'English Newspaper', 'Nepal', 'Tinkune, Kathmandu', '986123457', 'Bagmati', 'Kathmandu', 'Kathmandu', 'editor@kathmandupost.com', 'https://www.example.com', '1993-02-17', 'Kantipur Media Group', 'active', 102, 'Editorial Department', 'Sita oli', 'English-language daily newspaper', 85000.00, '2019-03-10', 'Full-Time', 'active', 'International Journalism', 'Masters in Mass Communication', 10, 'PMC-1002', 'international-news', 'International news and global affairs','Global news coverage', 'English', 'world-news.jpg', 'Kathmandu Post', '2026-11-21'),
(103, 'Onlinekhabar', 'Online News Portal', 'Nepal', 'Baneshwor, Kathmandu', '978567890', 'Bagmati', 'Kathmandu', 'Kathmandu', 'info@onlinekhabar.com', 'https://www.example.com', '2006-11-01', 'sunita olii', 'active', 103, 'Digital Media Department', 'prakriti oli', 'Digital news publishing organization', 65000.00, '2021-05-12', 'Full-Time', 'active', 'Digital Journalism', 'Bachelors in Journalism', 5, 'PMC-1003', 'digital-nepal-news', 'Latest digital news and technology updates', 'Digital news coverage', 'Nepali', 'digital-news.jpg', 'Onlinekhabar', '2026-11-22'),
(104, 'Nepal Television', 'Television', 'Nepal', 'Singha Durbar, Kathmandu', '980201234', 'Bagmati', 'Kathmandu', 'Kathmandu', 'info@ntv.org.np', 'https://www.example.com', '1985-01-31', 'Government of Nepal', 'active', 104, 'Broadcasting Department', 'nisana oli', 'National television broadcasting organization', 90000.00, '2018-07-01', 'Full-Time', 'active', 'Broadcast Journalism', 'Masters in Media Studies', 12, 'PMC-1004', 'national-broadcast', 'National news and television broadcasting', 'National broadcasting updates', 'Nepali', 'broadcast.jpg', 'Nepal Television', '2026-11-23');
 



