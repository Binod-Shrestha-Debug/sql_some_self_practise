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

SELECT * FROM AllStudents;
SELECT * FROM Branch;

-- over
SELECT StudentID,FirstName,Branch,MarksObtained,
       SUM(MarksObtained) OVER() AS AverageMarks
FROM AllStudents;

-- partition like group
SELECT StudentID,FirstName,Branch,MarksObtained,
       SUM(MarksObtained) OVER (Partition By Branch) AS AverageMarks
FROM AllStudents;

-- over count
SELECT StudentID,FirstName,Branch,MarksObtained,
       SUM(MarksObtained) OVER (Partition By Branch) AS AverageMarks,
	   COUNT(*) OVER() AS "number of branch"
FROM AllStudents;

-- partition like group with many aggregate 
SELECT StudentID,FirstName,Branch,MarksObtained,
       SUM(MarksObtained) OVER (Partition By Branch) AS AverageMarks,
	   COUNT(*) OVER (Partition By Branch) AS "number of branch"
FROM AllStudents;

-- all aggregate 
SELECT StudentID,FirstName,Branch,MarksObtained,
       AVG(MarksObtained) OVER (Partition By Branch) AS AverageMarks,
	   MAX(MarksObtained) OVER (Partition By Branch) AS maximum,
	   MIN(MarksObtained) OVER (Partition By Branch) AS minimum,
	   COUNT(*) OVER (Partition By Branch) AS "number of branch"
FROM AllStudents;

-- order by studentid
SELECT StudentID,FirstName,Branch,MarksObtained,
     SUM(MarksObtained) OVER(ORDER BY StudentID) as "Cumulative Sum" -- add one by one all repeat or not repeat
FROM AllStudents;

-- order by marks
SELECT StudentID,FirstName,Branch,MarksObtained,
     SUM(MarksObtained) OVER(ORDER BY MarksObtained) as "Cumulative Sum" --same number add
FROM AllStudents;


-- order by studentid
SELECT StudentID,FirstName,Branch,MarksObtained,
     SUM(MarksObtained) OVER(ORDER BY StudentID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as "Cumulative Sum"
FROM AllStudents;

-- order by marksobtained,nbounded preceding and current row
SELECT StudentID,FirstName,Branch,MarksObtained,
     SUM(MarksObtained) OVER(ORDER BY MarksObtained ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as "Cumulative Sum"
FROM AllStudents;

-- unbounded preceding and unbounded following
SELECT StudentID,FirstName,Branch,MarksObtained,
     SUM(MarksObtained) OVER(ORDER BY MarksObtained ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as "Cumulative Sum"
FROM AllStudents;

-- -- order by marksobtained,nbounded preceding and current row WITH PARTITION
SELECT StudentID,FirstName,Branch,MarksObtained,
     SUM(MarksObtained) OVER(PARTITION BY Branch ORDER BY MarksObtained ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as "Cumulative Sum"
FROM AllStudents;

-- -- order by marksobtained,nbounded preceding and UNBOUNDED FOLLOWING WITH PARTITION
SELECT StudentID,FirstName,Branch,MarksObtained,
     SUM(MarksObtained) OVER(PARTITION BY Branch ORDER BY MarksObtained ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as "PARTITION Sum"
FROM AllStudents;

-- COMBINE BOTH UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING AND CURRENT ROW
SELECT StudentID,FirstName,Branch,MarksObtained,
     SUM(MarksObtained) OVER(PARTITION BY Branch ORDER BY MarksObtained ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as "Current Sum",
     SUM(MarksObtained) OVER(PARTITION BY Branch ORDER BY MarksObtained ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as "following Sum"
FROM AllStudents;
