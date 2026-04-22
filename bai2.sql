create database CUSTOMERS_management;
use CUSTOMERS_management;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100), -- Allows NULL
    Age INT             -- No control over negative values
);
ALTER TABLE CUSTOMERS
CHANGE Email Email VARCHAR(100) NOT NULL;
ALTER TABLE CUSTOMERS
CHANGE Age Age INT CHECK (Age > 0);
select * from CUSTOMERS;
-- giải thích 
-- thêm ràng buộc tuổi phải lớn hơn 0, email không được để trống