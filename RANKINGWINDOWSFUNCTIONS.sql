CREATE TABLE AllStudents1 (
    StudentID INT NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Branch VARCHAR(100),
    Email VARCHAR(100),
    PhoneNo VARCHAR(20),
    MarksObtained INT
);
CREATE TABLE Branch (
    BranchID INT NOT NULL,
    BranchName VARCHAR(10),
    Capacity INT
);
INSERT INTO AllStudents1
(StudentID, FirstName, LastName, Branch, Email, PhoneNo, MarksObtained)
VALUES
(1, 'Aarav', 'Kumar', 'ECE', 'aarav.kumar@example.com', '1234567890', 800),
(2, 'Aditi', 'Sharma', 'CS', 'aditi.sharma@example.com', NULL, 900),
(3, 'Advait', 'Gupta', 'EE', NULL, '9876543210', 920),
(4, 'Aishwarya', 'Singh', 'ME', 'aishwarya.singh@example.com', '9988776655', 750),
(5, 'Akash', 'Verma', 'IT', NULL, NULL, 820),
(6, 'Ananya', 'Choudhary', 'ECE', 'ananya.choudhary@example.com', '9090909090', 930),
(7, 'Aniket', 'Yadav', 'CS', 'aniket.yadav@example.com', NULL, 850),
(8, 'Anisha', 'Shah', 'EE', NULL, '9999999999', 780),
(9, 'Anuj', 'Gupta', 'ME', 'anuj.gupta@example.com', '8888888888', 890),
(10, 'Arjun', 'Rao', 'IT', NULL, NULL, 760),
(11, 'Aryan', 'Patel', 'ECE', 'aryan.patel@example.com', '7777777777', 810),
(12, 'Ayush', 'Nair', 'CS', 'ayush.nair@example.com', NULL, 920),
(13, 'Bhavya', 'Deshpande', 'EE', NULL, '7777777777', 930),
(14, 'Chetan', 'Raj', 'ME', 'chetan.raj@example.com', '8765432109', 870),
(15, 'Daksh', 'Mehta', 'CS', 'daksh.mehta@example.com', NULL, 920),
(16, 'Diya', 'Sinha', 'EE', 'diya.sinha@example.com', '7654321098', 890),
(17, 'Tanvi', 'Rao', 'ME', 'tanvi.rao@example.com', '9090909090', 850);

INSERT INTO Branch (BranchID, BranchName, Capacity)
VALUES
(100, 'EE', 200),
(101, 'CSE', 200),
(102, 'ECE', 150),
(103, 'ME', 150),
(104, 'IT', 200);

SELECT * FROM AllStudents1;
SELECT * FROM Branch;

CREATE TABLE AllStudents (
    StudentID INT NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Branch VARCHAR(100),
    Email VARCHAR(100),
    PhoneNo VARCHAR(20),
    MarksObtained INT
);
CREATE TABLE Branch (
    BranchID INT NOT NULL,
    BranchName VARCHAR(10),
    Capacity INT
);
INSERT INTO AllStudents
(StudentID, FirstName, LastName, Branch, Email, PhoneNo, MarksObtained)
VALUES
(1, 'Aarav', 'Kumar', 'ECE', 'aarav.kumar@example.com', '1234567890', 800),
(2, 'Aditi', 'Sharma', 'CS', 'aditi.sharma@example.com', NULL, 900),
(3, 'Advait', 'Gupta', 'EE', NULL, '9876543210', 920),
(4, 'Aishwarya', 'Singh', 'ME', 'aishwarya.singh@example.com', '9988776655', 750),
(5, 'Akash', 'Verma', 'IT', NULL, NULL, 820),
(6, 'Ananya', 'Choudhary', 'ECE', 'ananya.choudhary@example.com', '9090909090', 930),
(7, 'Aniket', 'Yadav', 'CS', 'aniket.yadav@example.com', NULL, 850),
(8, 'Anisha', 'Shah', 'EE', NULL, '9999999999', 780),
(9, 'Anuj', 'Gupta', 'ME', 'anuj.gupta@example.com', '8888888888', 890),
(10, 'Arjun', 'Rao', 'IT', NULL, NULL, 760),
(11, 'Aryan', 'Patel', 'ECE', 'aryan.patel@example.com', '7777777777', 810),
(12, 'Ayush', 'Nair', 'CS', 'ayush.nair@example.com', NULL, 920),
(13, 'Bhavya', 'Deshpande', 'EE', NULL, '7777777777', 930),
(14, 'Chetan', 'Raj', 'ME', 'chetan.raj@example.com', '8765432109', 870),
(15, 'Daksh', 'Mehta', 'CS', 'daksh.mehta@example.com', NULL, 920),
(16, 'Diya', 'Sinha', 'EE', 'diya.sinha@example.com', '7654321098', 890),
(17, 'Tanvi', 'Rao', 'ME', 'tanvi.rao@example.com', '9090909090', 850);

INSERT INTO Branch (BranchID, BranchName, Capacity)
VALUES
(100, 'EE', 200),
(101, 'CSE', 200),
(102, 'ECE', 150),
(103, 'ME', 150),
(104, 'IT', 200);

SELECT * FROM AllStudents1;
SELECT * FROM Branch;

-- ROW NUMBER WITH ORDER ONLY AND OVER
SELECT
    StudentID,FirstName,Branch,MarksObtained,
    ROW_NUMBER() OVER(ORDER BY MarksObtained DESC) AS "ROW NUMBER"
FROM AllStudents1;

-- ROW NUMBER WITH ORDER ,PARTITION AND OVER
SELECT
    StudentID,FirstName,Branch,MarksObtained,
    ROW_NUMBER() OVER(PARTITION BY Branch ORDER BY MarksObtained DESC) AS "ROW NUMBER"
FROM AllStudents1;

-- RANK SKIP AND DENSE_RANK NOT SKIP
SELECT
    StudentID,FirstName,Branch,MarksObtained,
	ROW_NUMBER() OVER(ORDER BY MarksObtained DESC) AS "ROW NUMBER",
	RANK() OVER(ORDER BY MarksObtained DESC) AS "Rank",
	DENSE_RANK() OVER(ORDER BY MarksObtained DESC) AS "Dense_Rank"
FROM AllStudents1;

-- PARTION AND ORDER WITH ALL
SELECT
    StudentID,FirstName,Branch,MarksObtained,
	ROW_NUMBER() OVER(PARTITION BY Branch ORDER BY MarksObtained DESC) AS "ROW NUMBER",
	RANK() OVER(PARTITION BY Branch ORDER BY MarksObtained DESC) AS "Rank",
	DENSE_RANK() OVER(PARTITION BY Branch ORDER BY MarksObtained DESC) AS "Dense_Rank"
FROM AllStudents1;

-- ENTILE FUNCTION


