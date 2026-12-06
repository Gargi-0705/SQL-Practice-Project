CREATE DATABASE Practice;
USE Practice;

CREATE TABLE  Employee (
  Employee_ID INT,
  Employee_Name VARCHAR(50),
  Email VARCHAR(50),
  Phone_Number VARCHAR(50),
  Designation VARCHAR(50),
  Department VARCHAR(50)
);

SELECT * FROM Employee;

drop table Employee;

INSERT INTO Employee 
(Employee_ID, Employee_Name, Email, Phone_Number, Designation, Department)
VALUES
(101, 'Sharad', 'sharad@gmail.com', '9022533478', 'Senior Manager', 'Sales'),
(102, 'Neha', 'neha@gmail.com', '1234567890', 'Portfolio Manager', 'Sales'),
(103, 'Saurabh', 'saurabh@gmail.com', '2345678910', 'Investment Manager', 'IT'),
(104, 'Rishad', 'rishad@gmail.com', '3456789120', 'PNL Head', 'Sales'),
(105, 'Akash', 'akash@gmail.com', '4567891203', 'Team Lead', 'IT');


CREATE TABLE Department (
  Department_ID INT,
  Department_Name VARCHAR(50)
);

INSERT INTO Department 
(Department_ID, Department_Name)
VALUES
(1001, 'Sales'),
(1002, 'IT'),
(1003, 'Fintech'),
(1004, 'BPO'),
(1005, 'Pharma');

SELECT * FROM Department;



