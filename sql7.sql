USE Practice;

CREATE TABLE customerss (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    balance DECIMAL(10,2)
);

INSERT INTO customerss (id, name, city, balance)
VALUES
(1, 'Rahul', 'Pune', 45000),
(2, 'Amit', 'Mumbai', 25000),
(3, 'Priya', 'Kolkata', 55000),
(4, 'Sneha', 'Pune', 15000),
(5, 'Rohan', 'Mumbai', 65000),
(6, 'Anjali', 'Kolkata', 35000),
(7, 'Arjun', 'Pune', 8000),
(8, 'Pooja', 'Mumbai', 50000),
(9, 'Kavita', 'Kolkata', 20000),
(10, 'Sourav', 'Pune', 40000),
(11, 'Neha', 'Mumbai', 12000),
(12, 'Ayesha', 'Kolkata', 75000);

SELECT * FROM Customerss;

UPDATE Customerss
SET Balance = 60000
WHERE id = 1;

UPDATE Customerss
SET city = 'Mumbai'
WHERE id = 2;

UPDATE Customerss
SET balance = 75000
WHERE id = 3;

UPDATE Customerss
SET balance = balance + 5000
WHERE city = 'Kolkata';

DELETE FROM Customerss
WHERE id = 5;

DELETE FROM Customerss
WHERE balance < 10000;

SET SQL_SAFE_UPDATES = 0;

#where clause

SELECT *
FROM Customerss
WHERE city = 'Pune';

SELECT *
FROM Customerss
WHERE Balance > 30000;

SELECT *
FROM Customerss
WHERE balance < 20000;

SELECT *
FROM Customerss
where City = 'Kolkata';

SELECT *
FROM Customerss
WHERE balance = 50000;

#Logical Operators

SELECT *
FROM Customerss
WHERE city = 'Pune'
AND balance > 30000;

SELECT *
FROM Customerss
WHERE city = 'Kolkata'
OR city = 'Mumbai';

SELECT *
FROM Customerss
WHERE balance BETWEEN 20000 AND 60000;

SELECT *
FROM Customerss
WHERE NOT city = 'Pune';

SELECT * 
FROM Customerss
WHERE balance > 25000
AND city = 'Mumbai';

#SQL Clauses

SELECT * 
FROM Customerss 
ORDER BY name ASC;

SELECT *
FROM Customerss
ORDER BY balance DESC;

SELECT * 
FROM Customerss
ORDER BY balance DESC
LIMIT 3;

SELECT DISTINCT city
FROM Customerss;

SELECT *
FROM Customerss
WHERE name LIKE 'A%';

SELECT *
FROM Customerss
WHERE name LIKE '%a';

SELECT *
FROM Customerss
WHERE name LIKE '%ul%';

#Aggregate Functions and group by

SELECT COUNT(*)
FROM Customerss;

SELECT SUM(balance) as total_balance
FROM Customerss;

SELECT avg(balance) as average_balance
FROM Customerss;

SELECT MAX(balance) as maximum_balance
FROM Customerss;

SELECT MIN(balance) as minimum_balance
FROM Customerss;

SELECT city, COUNT(*) as total_customers
FROM Customerss
GROUP BY city;

SELECT city, avg(balance) as avg_balance
FROM Customerss
GROUP BY city;

SELECT city, SUM(balance) as total_balance
FROM Customerss
GROUP BY city;

SELECT city, COUNT(*) AS total_customers
FROM Customerss
GROUP BY city
having COUNT(*) > 2;

SELECT city, avg(balance) as avg_balance
from Customerss
GROUP BY city
having avg(balance) > 30000;

SELECT city, SUM(balance) as total_balance
FROM Customerss
GROUP BY city
having SUM(balance) > 100000;


