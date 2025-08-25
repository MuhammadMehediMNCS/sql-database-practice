-- Create Database
CREATE DATABASE InventoryManagementSystem;
GO

USE InventoryManagementSystem;
GO

-- Create Suppoliers Table
CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY IDENTITY(1,1),
    CompanyName NVARCHAR(100) NOT NULL,
    ContactName NVARCHAR(100),
    Phone NVARCHAR(20),
    Email NVARCHAR(100),
    Country NVARCHAR(50),
    City NVARCHAR(50),
    IsActive BIT DEFAULT 1,
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- Create Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(100) NOT NULL,
    [Description] NVARCHAR(255),
    Category NVARCHAR(50),
    SupplierID INT FOREIGN KEY REFERENCES Suppliers(SupplierID),
    UnitPrice DECIMAL(10, 2) NOT NULL,
    ReorderLevel INT DEFAULT 10,
    StockQuantity INT DEFAULT 0,
    IsDiscontinued BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- Create Inventory Transactions Table
CREATE TABLE InventoryTransactions (
    TransactionID INT PRIMARY KEY IDENTITY(1,1),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    TransactionType NVARCHAR(20) CHECK (TransactionType IN ('IN', 'OUT', 'ADJUST')),
    Quantity INT NOT NULL,
    TransactionDate DATETIME DEFAULT GETDATE(),
    ReferenceNote NVARCHAR(255) NULL,
    PerformedBy NVARCHAR(100)
);

-- Create Warehouses (গুদাম) Table
CREATE TABLE Warehouses (
    WarehouseID INT PRIMARY KEY IDENTITY(1,1),
    WarehouseName NVARCHAR(100),
    Location NVARCHAR(100),
    Manager NVARCHAR(100),
    IsActive BIT DEFAULT 1
);

-- Create Procuct Stock Per_Warehouse Table
CREATE TABLE ProductStockPerWarehouse (
    ID INT PRIMARY KEY IDENTITY(1,1),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    WarehouseID INT FOREIGN KEY REFERENCES Warehouses(WarehouseID),
    Quantity INT NOT NULL
);

-- Insert Data Suppliers Table
INSERT INTO Suppliers (CompanyName, ContactName, Phone, Email, Country, City) VALUES
('TechNova Ltd', 'John Doe', '0123456789', 'john@technova.com', 'USA', 'New York'),
('GreenFields Co', 'Alice Smith', '0198765432', 'alice@greenfields.com', 'Canada', 'Toronto'),
('SmartHome Inc', 'Robert Lee', '0172233445', 'robert@smarthome.com', 'Germany', 'Berlin'),
('EcoMarket', 'Linda Ray', '0161112233', 'linda@ecomarket.com', 'Australia', 'Melbourne'),
('VisionCorp', 'Michael Brown', '0189988776', 'michael@visioncorp.com', 'UK', 'London'),
('AgroTech BD', 'Karim Uddin', '0134455667', 'karim@agrotech.com', 'Bangladesh', 'Dhaka'),
('QuickSupply', 'Sonia Rahman', '0177788990', 'sonia@qsupply.com', 'Bangladesh', 'Sylhet'),
('Global Importers', 'Mark Johnson', '0145566778', 'mark@globalimport.com', 'USA', 'Chicago'),
('City Traders', 'Nadia Ali', '0156789045', 'nadia@citytraders.com', 'Bangladesh', 'Chattogram'),
('TransLogix', 'Farid Hasan', '0177700011', 'farid@translogix.com', 'India', 'Kolkata'),
('EcoPure Ltd', 'Tania Akter', '0161000001', 'tania@ecopure.com', 'Bangladesh', 'Khulna'),
('Sunrise Tech', 'Akash Roy', '0181122334', 'akash@sunrise.com', 'India', 'Mumbai'),
('UltraSoft', 'Jamal Hossain', '0192233445', 'jamal@ultrasoft.com', 'USA', 'Boston'),
('RiverEdge', 'Nasrin Jahan', '0130001122', 'nasrin@riveredge.com', 'Bangladesh', 'Barisal'),
('SpeedLine', 'David White', '0158889000', 'david@speedline.com', 'UK', 'Manchester'),
('TradeLink', 'Sarah Khan', '0179900888', 'sarah@tradelink.com', 'Canada', 'Vancouver'),
('NovaSource', 'Imran Kabir', '0139998877', 'imran@novasource.com', 'Bangladesh', 'Rajshahi'),
('ModernTech', 'Julia Gomes', '0144442233', 'julia@moderntech.com', 'France', 'Paris'),
('TechNest', 'Asif Reza', '0167665544', 'asif@technest.com', 'Bangladesh', 'Cumilla'),
('BizPoint', 'Maria Sultana', '0155556677', 'maria@bizpoint.com', 'India', 'Delhi'),
('AlphaMart', 'Shuvo Paul', '0187771110', 'shuvo@alphamart.com', 'Bangladesh', 'Narayanganj'),
('MegaStore', 'Zahid Khan', '0170011223', 'zahid@megastore.com', 'Pakistan', 'Lahore'),
('BlueOcean', 'Faria Amin', '0192344556', 'faria@blueocean.com', 'Malaysia', 'Kuala Lumpur'),
('iLink BD', 'Mamun Ahmed', '0168899001', 'mamun@ilinkbd.com', 'Bangladesh', 'Gazipur'),
('CityDeals', 'Rita Das', '0147890002', 'rita@citydeals.com', 'India', 'Bangalore'),
('BestLine', 'Anwar Ali', '0171100556', 'anwar@bestline.com', 'Nepal', 'Kathmandu'),
('BrightCom', 'Sabina Yasmin', '0155544332', 'sabina@brightcom.com', 'Bangladesh', 'Rangpur'),
('FineMart', 'Sayeed Islam', '0181100998', 'sayeed@finemart.com', 'Bangladesh', 'Mymensingh'),
('TopChoice', 'Mehnaz Rahman', '0176611223', 'mehnaz@topchoice.com', 'Bangladesh', 'Jashore');

-- Insert Data Products Table
INSERT INTO Products (ProductName, Description, Category, SupplierID, UnitPrice) VALUES
('Smart LED', 'Energy efficient lighting', 'Electronics', 1, 45.50),
('Office Chair', 'Ergonomic mesh chair', 'Furniture', 2, 120.00),
('Organic Rice', 'Premium long grain rice', 'Grocery', 3, 18.75),
('Marker Set', '12-pack permanent markers', 'Stationery', 4, 9.99),
('Bluetooth Speaker', 'Portable wireless speaker', 'Electronics', 5, 65.00),
('Printer Ink', 'High-quality cartridge', 'Stationery', 6, 22.00),
('Desk Lamp', 'LED study lamp', 'Furniture', 7, 35.00),
('Rice Cooker', 'Automatic rice cooker', 'Grocery', 8, 49.99),
('USB Hub', '4-port USB 3.0 hub', 'Electronics', 9, 15.00),
('Notebook Pack', '5 pcs ruled notebooks', 'Stationery', 10, 8.50),
('Sofa Set', '3-piece modern sofa', 'Furniture', 11, 450.00),
('Wireless Mouse', 'Rechargeable optical mouse', 'Electronics', 12, 25.00),
('Steel Bottle', 'Insulated water bottle', 'Grocery', 13, 12.99),
('LED Monitor', '24-inch full HD display', 'Electronics', 14, 135.00),
('Ceiling Fan', 'Silent motor fan', 'Electronics', 15, 60.00),
('Filing Cabinet', '4-drawer metal cabinet', 'Furniture', 16, 200.00),
('Keyboard Combo', 'Keyboard & Mouse combo', 'Electronics', 17, 29.00),
('Stapler Set', 'Heavy duty stapler kit', 'Stationery', 18, 14.75),
('Dining Table', '6-seater wooden table', 'Furniture', 19, 399.00),
('Washing Powder', 'Fresh fragrance powder', 'Grocery', 20, 7.50),
('Pen Drive', '32GB USB flash drive', 'Electronics', 21, 10.00),
('Mini Fridge', 'Small size freezer', 'Electronics', 22, 180.00),
('Ball Pen Box', 'Pack of 20 blue pens', 'Stationery', 23, 5.99),
('Floor Mat', 'Anti-slip bathroom mat', 'Furniture', 24, 9.50),
('Toaster', '2-slice electric toaster', 'Grocery', 25, 22.00),
('Power Strip', '6-socket extension', 'Electronics', 26, 16.00),
('Cupboard', '3-door wooden cupboard', 'Furniture', 27, 310.00),
('Hand Sanitizer', '500ml antibacterial gel', 'Grocery', 28, 6.50),
('Wireless Charger', 'Fast charging pad', 'Electronics', 29, 39.99),
('Ink Pad', 'Black ink rubber pad', 'Stationery', 30, 3.25);

-- Insert Data Warehouses Table
INSERT INTO Warehouses (WarehouseName, Location, Manager) VALUES
('Central Warehouse', 'Dhaka', 'Arif Hossain'),
('North Depot', 'Rangpur', 'Selina Begum'),
('South Storage', 'Barisal', 'Tanvir Ahmed'),
('East Hub', 'Sylhet', 'Nusrat Jahan'),
('West Point', 'Khulna', 'Fahim Reza'),
('Metro Storage', 'Chattogram', 'Rizwan Ali'),
('Comilla Store', 'Cumilla', 'Nargis Sultana'),
('Rajshahi Hub', 'Rajshahi', 'Emran Khan'),
('Jashore Depot', 'Jashore', 'Sonia Akter'),
('Mymensingh Store', 'Mymensingh', 'Anik Das'),
('Depot A', 'Dhaka', 'Rakibul Islam'),
('Depot B', 'Chattogram', 'Sharmin Akter'),
('Depot C', 'Sylhet', 'Kamal Uddin'),
('Depot D', 'Khulna', 'Afroza Khatun'),
('Depot E', 'Barisal', 'Kazi Mahmud'),
('Depot F', 'Rajshahi', 'Mohsin Rumi'),
('Depot G', 'Cumilla', 'Sabina Chowdhury'),
('Depot H', 'Rangpur', 'Ferdous Hasan'),
('Depot I', 'Mymensingh', 'Nazmul Huda'),
('Depot J', 'Gazipur', 'Tasnim Rahman'),
('Store K', 'Narayanganj', 'Alamgir Kabir'),
('Store L', 'Bogra', 'Farhana Yeasmin'),
('Store M', 'Tangail', 'Shamim Ahmed'),
('Store N', 'Jessore', 'Lamia Khan'),
('Store O', 'Dinajpur', 'Hasanul Banna'),
('Storage P', 'Noakhali', 'Sumon Ali'),
('Storage Q', 'Feni', 'Rebeka Sultana'),
('Storage R', 'Pabna', 'Ishfaq Ahmed'),
('Storage S', 'Kushtia', 'Afsana Parvin'),
('Storage T', 'Satkhira', 'Jannat Ara');

-- Insert Data ProductStockPerWarehouse Table
INSERT INTO ProductStockPerWarehouse (ProductID, WarehouseID, Quantity) VALUES
(1, 1, 40),
(2, 2, 30),
(3, 3, 20),
(4, 4, 50),
(5, 5, 60),
(6, 6, 10),
(7, 7, 35),
(8, 8, 28),
(9, 9, 15),
(10, 10, 22),
(11, 11, 33),
(12, 12, 18),
(13, 13, 45),
(14, 14, 12),
(15, 15, 27),
(16, 16, 17),
(17, 17, 39),
(18, 18, 23),
(19, 19, 30),
(20, 20, 21),
(21, 21, 34),
(22, 22, 26),
(23, 23, 19),
(24, 24, 29),
(25, 25, 24),
(26, 26, 14),
(27, 27, 38),
(28, 28, 11),
(29, 29, 42),
(30, 30, 36);

-- Insert Data InventoryTransactions Table
INSERT INTO InventoryTransactions (ProductID, TransactionType, Quantity, TransactionDate, ReferenceNote, PerformedBy) VALUES
(1, 'IN', 50, '2024-06-01', 'Initial stock', 'Admin'),
(2, 'OUT', 10, '2024-06-02', 'Sold items', 'SalesRep1'),
(3, 'ADJUST', 2, '2024-06-03', 'Damaged item', 'Manager'),
(4, 'IN', 100, '2024-06-04', 'Restock', 'Admin'),
(5, 'OUT', 20, '2024-06-05', 'Dispatched', 'SalesRep2'),
(6, 'IN', 30, '2024-06-06', 'Warehouse restock', 'Warehouse1'),
(7, 'OUT', 15, '2024-06-07', 'Retail delivery', 'SalesRep1'),
(8, 'ADJUST', 5, '2024-06-08', 'Lost items', 'AuditTeam'),
(9, 'IN', 40, '2024-06-09', 'Initial', 'Admin'),
(10, 'OUT', 25, '2024-06-10', 'Bulk sale', 'SalesRep2'),
(11, 'IN', 60, '2024-06-11', 'Inventory update', 'Warehouse2'),
(12, 'OUT', 5, '2024-06-12', 'Small sale', 'SalesRep1'),
(13, 'IN', 80, '2024-06-13', 'New arrival', 'Admin'),
(14, 'ADJUST', 3, '2024-06-14', 'Stock count fix', 'Manager'),
(15, 'OUT', 12, '2024-06-15', 'Returned', 'CustomerService'),
(16, 'IN', 90, '2024-06-16', 'Restock', 'Warehouse3'),
(17, 'OUT', 18, '2024-06-17', 'Sold', 'SalesRep1'),
(18, 'ADJUST', 1, '2024-06-18', 'Audit change', 'AuditTeam'),
(19, 'IN', 25, '2024-06-19', 'Restock', 'Admin'),
(20, 'OUT', 8, '2024-06-20', 'Retail order', 'SalesRep2'),
(21, 'IN', 45, '2024-06-21', 'Inventory update', 'Warehouse1'),
(22, 'OUT', 6, '2024-06-22', 'Damaged sale', 'SalesRep1'),
(23, 'ADJUST', 4, '2024-06-23', 'Audit correction', 'Manager'),
(24, 'IN', 70, '2024-06-24', 'Restock', 'Warehouse2'),
(25, 'OUT', 14, '2024-06-25', 'Customer return', 'SalesRep2'),
(26, 'IN', 100, '2024-06-26', 'Initial load', 'Admin'),
(27, 'OUT', 9, '2024-06-27', 'Retail sale', 'SalesRep1'),
(28, 'ADJUST', 2, '2024-06-28', 'Inventory correction', 'AuditTeam'),
(29, 'IN', 35, '2024-06-29', 'Stock top-up', 'Warehouse1'),
(30, 'OUT', 11, '2024-06-30', 'Dispatch', 'SalesRep2');

-- Sample SQL Queries : Products with stock below reorder level
SELECT * FROM Products
WHERE StockQuantity < ReorderLevel;

-- Sample SQL Queries : Find Suppliers with name starting with "Tech"
SELECT * FROM Suppliers
WHERE CompanyName LIKE 'Tech%';

-- Sample SQL Queries : Products from selected categories
SELECT * FROM Products
WHERE Category IN ('Electronics', 'Grocery');

-- Sample SQL Queries : Products priced between 50 and 200
SELECT * FROM Products
WHERE UnitPrice BETWEEN 50 AND 200;

-- Sample SQL Queries : Inventory transactions without a note
SELECT * FROM InventoryTransactions
WHERE ReferenceNote IS NULL;

-- Sample SQL Queries : Products that are not discontinued
SELECT * FROM Products
WHERE NOT IsDiscontinued = 1;

-- Sample SQL Queries : Find active suppliers in Bangladesh
SELECT * FROM Suppliers
WHERE Country = 'Bangladesh' AND IsActive = 1;

-- Sample SQL Queries : Products out of stock or discontinued
SELECT * FROM Products
WHERE StockQuantity = 0 OR IsDiscontinued = 1;

-- Sample SQL Queries : Show product names with their supplier company
SELECT P.ProductName, S.CompanyName
FROM Products P
JOIN Suppliers S ON P.SupplierID = S.SupplierID;

-- Sample SQL Queries : Products from Bangladesh-based suppliers
SELECT P.ProductName, S.Country
FROM Products P
JOIN Suppliers S ON P.SupplierID = S.SupplierID
WHERE S.Country = 'Bangladesh';

-- Extra : Stock is below the re-order level
SELECT ProductName, StockQuantity, ReorderLevel
FROM Products
WHERE StockQuantity < ReorderLevel AND IsDiscontinued = 0;

-- Extra : All transactions within the last month
SELECT * FROM InventoryTransactions
WHERE TransactionDate BETWEEN '2025-06-01' AND '2025-06-30';

-- Extra : “Electronics” or “Accessories” category products that are available
SELECT * FROM Products
WHERE Category IN ('Electronics', 'Accessories')
AND IsDiscontinued = 0;

-- Extra : There is no supplier email
SELECT * FROM Suppliers
WHERE Email IS NULL;

-- ===========================================
-- Stored Procedure: AdjustStock (for any stock change)
-- ===========================================
GO
CREATE PROCEDURE AdjustStock
    @ProductID INT,
    @TransactionType NVARCHAR(20),
    @Quantity INT,
    @ReferenceNote NVARCHAR(255),
    @PerformedBy NVARCHAR(100)
AS
BEGIN
    -- Insert transaction record
    INSERT INTO InventoryTransactions (ProductID, TransactionType, Quantity, ReferenceNote, PerformedBy)
    VALUES (@ProductID, @TransactionType, @Quantity, @ReferenceNote, @PerformedBy);

    -- Update stock immediately
    UPDATE Products
    SET StockQuantity = StockQuantity + @Quantity
    WHERE ProductID = @ProductID;
END;
GO

-- ===========================================
-- Trigger: Auto-update product stock after each new transaction
-- ===========================================
GO
CREATE TRIGGER trg_AutoUpdateStock
ON InventoryTransactions
AFTER INSERT
AS
BEGIN
    UPDATE P
    SET P.StockQuantity = P.StockQuantity + I.Quantity
    FROM Products P
    INNER JOIN inserted I ON P.ProductID = I.ProductID;
END;
GO

-- ===========================================
-- View: Monthly Transaction Report
-- ===========================================
GO
CREATE VIEW MonthlyTransactionReport AS
SELECT 
    P.ProductName,
    IT.TransactionType,
    IT.Quantity,
    IT.TransactionDate,
    FORMAT(IT.TransactionDate, 'MMMM yyyy') AS MonthYear,
    IT.PerformedBy
FROM InventoryTransactions IT
JOIN Products P ON P.ProductID = IT.ProductID;
GO

-- ===========================================
-- View: Reorder Alert
-- ===========================================
GO
CREATE VIEW ReorderAlert AS
SELECT 
    ProductID,
    ProductName,
    StockQuantity,
    ReorderLevel,
    (ReorderLevel - StockQuantity) AS Shortage
FROM Products
WHERE StockQuantity < ReorderLevel AND IsDiscontinued = 0;
GO
