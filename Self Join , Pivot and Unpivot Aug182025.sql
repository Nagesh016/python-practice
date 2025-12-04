Create Database Practise
use Practise
Create Table Customers (
CustomerID Int Primary Key,
FirstName Varchar(50),
LastName Varchar(50),
Email Varchar(50),
Country Varchar(50),
JoinDate Date
)

Insert Into Customers Values
(1,'John', 'Doe', 'john.doe@email.com' ,'USA','2021-05-15'),
(2, 'Priya' , 'Sharma','priya.sharma@email.com','India','2022-01-10'),
(3, 'Carlos', 'Mendez', 'carlos.mendez@email.com', 'Mexico', '2020-09-05')

Select *from Customers

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2)
);

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 750.00),
(102, 'Mobile Phone', 'Electronics', 500.00),
(103, 'Headphones', 'Accessories', 80.00),
(104, 'Office Chair', 'Furniture', 150.00);

-- Orders
INSERT INTO Orders VALUES
(1001, 1, '2023-01-15', 830.00),
(1002, 2, '2023-02-20', 1500.00),
(1003, 1, '2023-03-05', 80.00);

-- Order Details
INSERT INTO OrderDetails VALUES
(1, 1001, 101, 1, 750.00),
(2, 1001, 103, 1, 80.00),
(3, 1002, 102, 3, 1500.00),
(4, 1003, 103, 1, 80.00);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(12,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Order Details Table (Line Items)
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    LineTotal DECIMAL(12,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

Select * from Products

CREATE TABLE emp (
    eid INT PRIMARY KEY,
    name VARCHAR(50),
    dept VARCHAR(50),
    salrey DECIMAL(10,2),
    Manager_ID INT
);
INSERT INTO emp (eid, name, dept, salrey, Manager_ID) VALUES
(1, 'John Smith', 'IT', 60000.00, 3),
(2, 'Priya Sharma', 'HR', 50000.00, 5),
(3, 'Carlos Mendez', 'IT', 80000.00, NULL),
(4, 'Emily Davis', 'Finance', 55000.00, 6),
(5, 'Raj Kumar', 'HR', 75000.00, NULL);


Select * from emp
SELECT e.name AS EmployeeName, e.salrey AS EmployeeSalary,
FROM emp e
JOIN emp m ON e.Manager_ID = m.eid
WHERE e.salrey > m.salrey

Select * from emp
where Manager_ID is null and dept = 'IT'


-- Create table
CREATE TABLE SalesData (
    SaleDate DATE,
    Category VARCHAR(50),
    SalesAmt DECIMAL(10,2)
);

-- Insert sample rows
INSERT INTO SalesData (SaleDate, Category, SalesAmt) VALUES
('2023-01-01', 'Hardware', 100),
('2023-01-01', 'Tech', 250),
('2023-02-01', 'Hardware', 400),
('2023-02-01', 'Tech', 550),
('2023-02-01', 'Hardware', 600),
('2023-03-01', 'Tech', 250),
('2023-03-01', 'Hardware', 500),
('2023-03-01', 'Tech', 1150);

select * from SalesData

Select SaleDate,
SUM(CASE When Category = 'Hardware' THEN SalesAmt ELSE 0 END) as HardwareSales,
SUM(CASE When Category = 'Tech' THEN SalesAmt ELSE 0 END) as TechSales
From SalesData
Group by SaleDate

Create Table StudentsScore (
Student Varchar(50),
Math Int , Science Int
)
Insert Into StudentsScore Values 
('A' , 50 , 60),
('B', 60 , 10),
('C' , 50 , 20)

Select * from StudentsScore

Select Student ,
'Math' as Subject ,
Math as Marks
From StudentsScore
Union All
Select Student ,
'Science' as Subject,
Science as Marks
From StudentsScore

-- Create table
CREATE TABLE SalesByQuarter (
    Product VARCHAR(50),
    Q1 INT,
    Q2 INT,
    Q3 INT,
    Q4 INT
);

-- Insert sample data
INSERT INTO SalesByQuarter (Product, Q1, Q2, Q3, Q4) VALUES
('Laptop', 200, 250, 300, 400),
('Mobile', 150, 180, 220, 260);
Select * from SalesByQuarter

Select PRODUCT ,
'Q1' as Quarter ,
Q1 as Sales
From SalesByQuarter
Union ALL
Select PRODUCT ,
'Q2' , Q2 from SalesByQuarter
Union ALL
Select PRODUCT ,'Q3', Q3 from SalesByQuarter
Union ALL
Select PRODUCT, 'Q4' , Q4 from SalesByQuarter

-- Create table
CREATE TABLE ProductQuarterSales (
    Product VARCHAR(50),
    Quarter VARCHAR(10),
    Sales INT
);

-- Insert sample data
INSERT INTO ProductQuarterSales (Product, Quarter, Sales) VALUES
('Laptop', 'Q1', 200),
('Laptop', 'Q2', 250),
('Laptop', 'Q3', 300),
('Laptop', 'Q4', 400),
('Mobile', 'Q1', 150),
('Mobile', 'Q2', 180),
('Mobile', 'Q3', 220),
('Mobile', 'Q4', 260);

Select * from ProductQuarterSales
Select PRODUCT ,
SUM(Case when Quarter = 'Q1' Then Sales Else 0 End) as Q1,
SUM(Case when Quarter = 'Q2' Then Sales Else 0 End) as Q2,
SUM(Case when Quarter = 'Q3' Then Sales Else 0 End) as Q3,
SUM(Case when Quarter = 'Q4' Then Sales Else 0 End) as Q4
From ProductQuarterSales
group by PRODUCT

Select * from SalesByQuarter

Select PRODUCT , Quarter , Sales
From SalesByQuarter
Unpivot (
	Sales for Quarter IN (Q1 , Q2, Q3, Q4) ) as unpvt

Select Student , Subject , Marks 
From StudentsScore
Unpivot (
Marks For Subject IN (Math , Science) ) As abc

Select * from StudentsScore

Select Student, 'Math' as Subject , Math as Marks
From StudentsScore
Union ALL
Select Student , 'Science' , Science as Marks
