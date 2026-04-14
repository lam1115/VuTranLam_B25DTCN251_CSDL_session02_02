-- Ở Email nhiều khách hàng không có email nên thêm NOT NULL để khách hàng phải nhập email. Ngoài ra email nên là độc nhất vì vậy thêm UNIQUE.
-- Việc người dùng nhập giá trị của Age = -5 thì phải thêm CHECK(Age >= 0) để khách hàng không nhập giá trị âm cho tuổi.

CREATE DATABASE customers_management;
USE customers_management;

CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT
);

ALTER TABLE CUSTOMERS 
MODIFY Email VARCHAR(100) NOT NULL UNIQUE,
MODIFY Age INT CHECK(Age >= 0);

SELECT * FROM CUSTOMERS;