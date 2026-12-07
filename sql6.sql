USE Practice;

CREATE TABLE Branches(
  Branch_id INT primary key,
  Branch_Name VARCHAR(100) not null UNIQUE,
  City VARCHAR(50) not null ,
  IFSC_Code CHAR(15) UNIQUE,
  Established_Date DATE not null
);

CREATE TABLE Customer(
   Customer_id INT primary key,
   Branch_id INT not null,
   Customer_Name VARCHAR(50) not null,
   Gender VARCHAR(20) not null,
   DOB DATE not null,
   Mobile_Number bigint UNIQUE,
   Email VARCHAR(100) UNIQUE,
   Foreign key (Branch_id) references Branches(Branch_id)
);

DROP TABLE Customer;

CREATE TABLE Accountss(
   Account_id bigint primary key,
   Customer_id INT not null,
   Branch_id INT not null,
   Account_type VARCHAR(50) not null,
   Balance DECIMAL(12,2) default 0,
   Opening_date DATE not null,
   Account_Status VARCHAR(20) default 'Active',
   Foreign key (Customer_id) references Customer(Customer_id),
   Foreign key (Branch_id) references Branches(Branch_id)
);

DROP TABLE Accountss;

CREATE TABLE Transactions(
   Transaction_id BIGINT primary key,
   Account_id BIGINT,
   Transaction_type ENUM('Credit','Debit') not null,
   Amount DECIMAL(12,2) CHECK (Amount>0),
   Transaction_date DATE,
   Payment_Mode VARCHAR(20) DEFAULT 'Cash',
   foreign key (Account_id) references Accountss(Account_id)
);

CREATE TABLE Loans(
   Loan_id int primary key,
   Customer_id int,
   Branch_id int,
   Loan_type VARCHAR(50) NOT NULL,
   Loan_amount DECIMAL(12,2) NOT NULL,
   Loan_date DATE not null,
   Loan_status VARCHAR(20) Default 'Not Paid',
   foreign key (Customer_id) references Customer(Customer_id),
   foreign key (Branch_id) references Branches(Branch_id)
);

INSERT INTO Branches
(Branch_id, Branch_Name, City, IFSC_Code, Established_Date)
VALUES
(101, 'Pune Main Branch', 'Pune','PUNB0000101', '2010-05-15'), 
(102, 'Mumbai Central', 'Mumbai','PUNB0000102', '2012-08-20'),
(103, 'Nashik Branch', 'Nashik','PUNB0000103', '2015-03-10'),
(104, 'Delhi Branch', 'Delhi','PUNB0000104', '2018-11-25'),
(105, 'Bangalore Branch', 'Bangalore','PUNB0000105', '2020-01-05');

INSERT INTO Customer
(Customer_id, Branch_id, Customer_Name, Gender, DOB, Mobile_Number, Email)
VALUES
(1, 101, 'Rahul Sharma', 'Male','1998-05-12', '9876543210','rahul@gmail.com'),
(2, 102, 'Priya Patil', 'Female','2000-08-15', '9876543211','priya@gmail.com'),
(3, 103, 'Amit Joshi', 'Male','1995-02-20', '9876543212','amit@gmail.com'),
(4, 104, 'Sneha Kulkarni', 'Female','1999-11-10', '9876543213', 'sneha@gmail.com'),
(5, 105, 'Rohan Desai', 'Male','1997-06-25', '9876543214','rohan@gmail.com');

INSERT INTO Accountss
( Account_id , Customer_id, Branch_id, Account_type, Balance, Opening_date, Account_Status )
VALUES
(10001, 1, 101, 'Savings',50000.00, '2024-01-10', 'Active'),
(10002, 2, 102, 'Current',85000.00, '2023-05-15', 'Active'),
(10003, 3, 103, 'Savings',25000.00, '2024-07-20', 'Active'),
(10004, 4, 104, 'Salary',60000.00, '2025-02-10', 'Active'),
(10005, 5, 105, 'Savings',95000.00, '2023-09-12', 'Active');

INSERT INTO Transactions
(Transaction_id, Account_id, Transaction_type, Amount,  Transaction_date, Payment_Mode)
VALUES
(501, 10001, 'Credit', 10000.00,'2026-12-01', 'UPI'),
(502, 10002, 'Debit', 5000.00,'2026-12-02', 'ATM'),
(503, 10003, 'Credit', 15000.00,'2026-12-03', 'Online'),
(504, 10004, 'Debit', 2000.00,'2026-12-04','ATM'),
(505, 10005, 'Credit', 25000.00,'2026-12-05', 'UPI');

INSERT INTO Loans 
(Loan_id, Customer_id, Branch_id, Loan_type, Loan_amount, Loan_date, Loan_status)
VALUES
(201, 1, 101, 'Home Loan',2500000.00,'2025-01-10', 'Approved'),
(202, 2, 102, 'Personal Loan',300000.00, '2025-03-15', 'Approved'),
(203, 3, 103, 'Car Loan',600000.00,'2025-06-20', 'Pending'),
(204, 4, 104, 'Education Loan',500000.00,'2025-08-10', 'Approved'),
(205, 5, 105, 'Business Loan',1000000.00,'2025-09-12', 'Pending');

SELECT * FROM Branches;
SELECT * FROM Customer;
SELECT * FROM Accountss;
SELECT * FROM Transactions;

 DESCRIBE Transactions;
 SELECT * FROM Loans;
 
 ALTER TABLE Customer ADD Gender VARCHAR(20); #Gender already exits in my table.
 ALTER TABLE Customer ADD Address VARCHAR(100) NOT NULL;
 ALTER TABLE Customer MODIFY Mobile_Number VARCHAR(20);
 ALTER TABLE Accountss ADD Nominee_name VARCHAR(30);
 ALTER TABLE Customer RENAME Full_name;
 ALTER TABLE Accountss MODIFY Balance DECIMAL(15,2);
 ALTER TABLE Customer DROP COLUMN Gender;
 
 
 CREATE TABLE Temporary_Accounts (
     Acc_id INT,
     Acc_type VARCHAR(20),
     Acc_balance DECIMAL(12,2)
);

TRUNCATE TABLE Temporary_Accounts;

drop table Temporary_Accounts;

#Difference between DROP AND TRUNCATE

#DROP drops the whole table while the TRUNCATE drops only the data inserted in the columns.

# One customer can have multiple bank accounts.
# Yes the multiple customers can belong to same branch.
# MODIFY: Changes the datatype, size, or constraints of a column without changing its name. CHANGE: Can change both the column name and its datatype, size, or constraints.
# Yes a table can have multiple foreign keys.
# If we try to drop the parent table referenced to other tables it usually throws an error.
# We use FOREIGN KEYS in a banking database to establish relationships between different tables and maintain data integrity.
# Yes we can add a primary key after creating a table by using ALTER and ADD

     
 
 
 






   
 
   


   
   
   

   
   
