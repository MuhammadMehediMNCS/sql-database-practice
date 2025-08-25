-- Create Database
CREATE DATABASE ShopDB
GO

USE ShopDB
GO

-- Product Table
CREATE TABLE Product (
	ProductID INT PRIMARY KEY IDENTITY,
	[Name] NVARCHAR(100),
	[Description] NVARCHAR(255),
	Price DECIMAL(10,2),
	Stock INT
);
GO

-- Customer Table
CREATE TABLE Customer (
	CustomerID INT PRIMARY KEY IDENTITY,
	[Name] NVARCHAR(100),
	Email NVARCHAR(100),
	Phone NVARCHAR(20),
	[Address] NVARCHAR(max) NULL DEFAULT('BD')
);
GO

-- Order Table
CREATE TABLE Orders (
	OrderID INT PRIMARY KEY IDENTITY,
	CustomerID INT,
	OrderDate DATETIME DEFAULT GETDATE(),
	FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
GO

-- Order Item Table
CREATE TABLE OrderItem (
	OrderItemID INT PRIMARY KEY IDENTITY,
	OrderID INT,
	ProductID INT,
	Quantity INT,
	PriceAtPurchas DECIMAL(10,2),
	FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
	FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);
GO

-- Insert Products
INSERT INTO Product ([Name], [Description], Price, Stock) VALUES
('Laptop', 'High-end Laptop', 15000.00, 10),
('Mouse', 'Wireless Mouse', 25.00, 50)

-- Insert Customers
INSERT INTO Customer ([Name], Email, Phone) VALUES
('Alice', 'alice@example.com', '123456789'),
('Bob', 'bob@example.com', '0987654321')

-- Insert Order
INSERT INTO Orders (CustomerID) VALUES (1)

-- Insert Order Items
INSERT INTO OrderItem (OrderID, ProductID, Quantity, PriceAtPurchas) VALUES
(1, 1, 1, 1500.00),
(1, 2, 2, 25.00)

-- Update Product Stock
UPDATE Product SET Stock = Stock - 1
WHERE ProductID = 1;

-- Update Customer Email
UPDATE Customer SET Email = 'alicenew@example.com'
WHERE CustomerID = 1;

-- Delete an Order Item
DELETE FROM OrderItem
WHERE OrderItemID = 2;

-- All Product in Stock
SELECT * FROM Product WHERE Stock <= 0;

-- Order by Alice
SELECT * FROM Orders
WHERE CustomerID = (SELECT CustomerID FROM Customer WHERE [Name] = 'Alice');

-- SELECT CustomerID, Phone, [Name] FROM Customer WHERE [Name] = 'Alice'

-- High-Value Produt
SELECT * FROM Product WHERE Price > 100;

-- Inner Join
SELECT 
    o.OrderID,
    c.Name AS CustomerName,
    p.Name AS ProductName,
    oi.Quantity,
    oi.PriceAtPurchas,
    o.OrderDate
FROM OrderItem oi
INNER JOIN Orders o ON oi.OrderID = o.OrderID
INNER JOIN Customer c ON o.CustomerID = c.CustomerID
INNER JOIN Product p ON oi.ProductID = p.ProductID;

--Left Join
SELECT 
    o.OrderID,
    c.Name AS CustomerName,
    p.Name AS ProductName,
    oi.Quantity,
    oi.PriceAtPurchas,
    o.OrderDate
FROM OrderItem oi
LEFT JOIN Orders o ON oi.OrderID = o.OrderID
LEFT JOIN Customer c ON o.CustomerID = c.CustomerID
LEFT JOIN Product p ON oi.ProductID = p.ProductID;

-- Right Join
SELECT 
    o.OrderID,
    c.Name AS CustomerName,
    p.Name AS ProductName,
    oi.Quantity,
    oi.PriceAtPurchas,
    o.OrderDate
FROM OrderItem oi
RIGHT JOIN Orders o ON oi.OrderID = o.OrderID
RIGHT JOIN Customer c ON o.CustomerID = c.CustomerID
RIGHT JOIN Product p ON oi.ProductID = p.ProductID;

-- Full Join
SELECT 
    o.OrderID,
    c.Name AS CustomerName,
    p.Name AS ProductName,
    oi.Quantity,
    oi.PriceAtPurchas,
    o.OrderDate
FROM OrderItem oi
FULL OUTER JOIN Orders o ON oi.OrderID = o.OrderID
FULL OUTER JOIN Customer c ON o.CustomerID = c.CustomerID
FULL OUTER JOIN Product p ON oi.ProductID = p.ProductID;