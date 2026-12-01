CREATE TABLE restaurants_details (
    restaurant_id SERIAL PRIMARY KEY,
    restaurant_name VARCHAR(150) NOT NULL,
    restaurant_type VARCHAR(50),
    owner_name VARCHAR(100),
    registration_number VARCHAR(50) UNIQUE,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20) UNIQUE,
    website TEXT UNIQUE,
    country VARCHAR(50),
    state VARCHAR(100),
    city VARCHAR(100),
    street_address TEXT,
    postal_code INT,
    opening_time TIME,
    closing_time TIME,
    opening_days VARCHAR(100),
    seating_capacity INT,
    total_branches INT DEFAULT 1,
    established_date DATE,
    average_rating DECIMAL(2,1),
    description TEXT,
    restaurant_status VARCHAR(30) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM restaurants_details;
INSERT INTO restaurants_details (
    restaurant_name,
    restaurant_type,
    owner_name,
    registration_number,
    email_address,
    phone,
    website,
    country,
    state,
    city,
    street_address,
    postal_code,
    opening_time,
    closing_time,
    opening_days,
    seating_capacity,
    total_branches,
    established_date,
    average_rating,
    description,
    restaurant_status
)
VALUES
('Himalayan Kitchen', 'Nepali', 'Ram Sharma', 'REG001', 'himalayan@gmail.com', '9800000001', 'https://himalayankitchen.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Thamel', 44600, '09:00', '22:00', 'Sunday-Saturday', 80, 2, '2018-05-10', 4.5, 'Traditional Nepali food restaurant', 'Active'),

('Spice Garden', 'Indian', 'Amit Kumar', 'REG002', 'spicegarden@gmail.com', '9800000002', 'https://spicegarden.example', 'Nepal', 'Bagmati', 'Lalitpur', 'Jhamsikhel', 44700, '10:00', '23:00', 'Sunday-Saturday', 100, 3, '2019-03-15', 4.6, 'Indian cuisine and traditional spices', 'Active'),

('Pizza Palace', 'Italian', 'Suman Shrestha', 'REG003', 'pizzapalace@gmail.com', '9800000003', 'https://pizzapalace.example', 'Nepal', 'Bagmati', 'Kathmandu', 'New Baneshwor', 44600, '11:00', '22:00', 'Sunday-Saturday', 60, 2, '2020-01-20', 4.2, 'Italian pizza and pasta restaurant', 'Active'),

('Sushi World', 'Japanese', 'Kenji Rai', 'REG004', 'sushiworld@gmail.com', '9800000004', 'https://sushiworld.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Durbar Marg', 44600, '12:00', '22:00', 'Sunday-Saturday', 50, 1, '2021-06-12', 4.7, 'Japanese sushi and seafood restaurant', 'Active'),

('Burger House', 'Fast Food', 'Bikash Gurung', 'REG005', 'burgerhouse@gmail.com', '9800000005', 'https://burgerhouse.example', 'Nepal', 'Bagmati', 'Bhaktapur', 'Suryabinayak', 44800, '10:00', '23:00', 'Sunday-Saturday', 70, 2, '2017-08-25', 4.1, 'Burgers and fast food', 'Active'),

('Royal Thakali', 'Thakali', 'Hari Thapa', 'REG006', 'royalthakali@gmail.com', '9800000006', 'https://royalthakali.example', 'Nepal', 'Gandaki', 'Pokhara', 'Lakeside', 33700, '08:00', '22:00', 'Sunday-Saturday', 120, 4, '2016-04-18', 4.8, 'Authentic Thakali food', 'Active'),

('Dragon Restaurant', 'Chinese', 'Chen Lama', 'REG007', 'dragonrestaurant@gmail.com', '9800000007', 'https://dragonrestaurant.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Boudha', 44600, '11:00', '22:30', 'Sunday-Saturday', 90, 2, '2019-11-05', 4.3, 'Chinese food and noodles', 'Active'),

('Green Leaf Cafe', 'Cafe', 'Anita Karki', 'REG008', 'greenleaf@gmail.com', '9800000008', 'https://greenleaf.example', 'Nepal', 'Bagmati', 'Lalitpur', 'Patan', 44700, '07:00', '20:00', 'Sunday-Saturday', 40, 1, '2022-02-14', 4.4, 'Coffee, snacks and healthy meals', 'Active'),

('Ocean Blue', 'Seafood', 'Ramesh Rai', 'REG009', 'oceanblue@gmail.com', '9800000009', 'https://oceanblue.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Lazimpat', 44600, '12:00', '23:00', 'Sunday-Saturday', 85, 2, '2020-09-10', 4.5, 'Fresh seafood restaurant', 'Active'),

('Sweet Corner', 'Bakery', 'Puja Shrestha', 'REG010', 'sweetcorner@gmail.com', '9800000010', 'https://sweetcorner.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Koteshwor', 44600, '06:00', '21:00', 'Sunday-Saturday', 30, 3, '2015-12-01', 4.2, 'Bakery, cakes and desserts', 'Active'),

('Korean BBQ House', 'Korean', 'Min Rai', 'REG011', 'koreanbbq@gmail.com', '9800000011', 'https://koreanbbq.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Jhamsikhel', 44700, '12:00', '22:00', 'Sunday-Saturday', 65, 1, '2021-03-22', 4.6, 'Korean barbecue and traditional dishes', 'Active'),

('Momo Station', 'Fast Food', 'Nabin Tamang', 'REG012', 'momostation@gmail.com', '9800000012', 'https://momostation.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Chabahil', 44600, '10:00', '21:00', 'Sunday-Saturday', 45, 5, '2018-07-19', 4.3, 'Special varieties of momo', 'Active'),

('The Italian Table', 'Italian', 'David Gurung', 'REG013', 'italiantable@gmail.com', '9800000013', 'https://italiantable.example', 'Nepal', 'Gandaki', 'Pokhara', 'Lakeside', 33700, '11:00', '22:00', 'Sunday-Saturday', 75, 2, '2020-05-30', 4.7, 'Italian pasta and fine dining', 'Active'),

('Mountain View Diner', 'Multi-cuisine', 'Prakash Thapa', 'REG014', 'mountainview@gmail.com', '9800000014', 'https://mountainview.example', 'Nepal', 'Koshi', 'Dharan', 'Bhanuchowk', 56700, '08:00', '22:00', 'Sunday-Saturday', 100, 2, '2017-10-15', 4.4, 'Multi-cuisine family restaurant', 'Active'),

('Urban Cafe', 'Cafe', 'Sita Adhikari', 'REG015', 'urbancafe@gmail.com', '9800000015', 'https://urbancafe.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Putalisadak', 44600, '07:30', '20:30', 'Sunday-Saturday', 35, 1, '2023-01-05', 4.1, 'Modern cafe with coffee and snacks', 'Active'),

('Tandoori Flames', 'Indian', 'Raj Patel', 'REG016', 'tandooriflames@gmail.com', '9800000016', 'https://tandooriflames.example', 'Nepal', 'Madhesh', 'Birgunj', 'Adarshanagar', 44300, '11:00', '23:00', 'Sunday-Saturday', 90, 2, '2016-06-20', 4.5, 'Indian tandoori and grilled food', 'Active'),

('Lake Side Grill', 'Grill', 'Manoj Gurung', 'REG017', 'lakesidegrill@gmail.com', '9800000017', 'https://lakesidegrill.example', 'Nepal', 'Gandaki', 'Pokhara', 'Lakeside', 33700, '12:00', '23:00', 'Sunday-Saturday', 110, 2, '2019-08-11', 4.6, 'Grilled food and family dining', 'Active'),

('Veggie Delight', 'Vegetarian', 'Maya Shrestha', 'REG018', 'veggiedelight@gmail.com', '9800000018', 'https://veggiedelight.example', 'Nepal', 'Bagmati', 'Lalitpur', 'Jawalakhel', 44700, '09:00', '21:00', 'Sunday-Saturday', 55, 1, '2022-04-09', 4.3, 'Pure vegetarian restaurant', 'Active'),

('Royal Dining', 'Fine Dining', 'Ashok Basnet', 'REG019', 'royaldining@gmail.com', '9800000019', 'https://royaldining.example', 'Nepal', 'Bagmati', 'Kathmandu', 'Naxal', 44600, '12:00', '23:00', 'Sunday-Saturday', 150, 3, '2014-02-17', 4.9, 'Premium fine dining experience', 'Active'),

('Food Junction', 'Multi-cuisine', 'Deepak KC', 'REG020', 'foodjunction@gmail.com', '9800000020', 'https://foodjunction.example', 'Nepal', 'Lumbini', 'Butwal', 'Traffic Chowk', 32900, '09:00', '22:00', 'Sunday-Saturday', 95, 2, '2018-11-28', 4.2, 'Multi-cuisine restaurant for families', 'Active');

SELECT * FROM restaurants_details ORDER BY restaurant_id ASC;

ALTER TABLE restaurants_details 
RENAME COLUMN email TO email_address;

TRUNCATE TABLE restaurants_details;
TRUNCATE TABLE restaurants_details RESTART IDENTITY;

DELETE FROM restaurants_details 
WHERE restaurant_type='Indian';

ALTER TABLE restaurants_details 
DROP COLUMN phone;

UPDATE restaurants_details 
SET owner_name='Nisana Oli'
WHERE restaurant_id=6;

ALTER TABLE restaurants_details 
ALTER COLUMN postal_code SET NOT NULL;

ALTER TABLE restaurants_details 
ALTER COLUMN  seating_capacity 
TYPE SMALLINT
USING  seating_capacity::SMALLINT;


ALTER TABLE restaurants_details 
ALTER COLUMN  total_branches 
TYPE BIGINT
USING  total_branches ::BIGINT;

