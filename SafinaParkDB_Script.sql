
-- Create Database
CREATE DATABASE SafinaParkDB;
GO

USE SafinaParkDB;
GO

-- Create EntryTickets table
CREATE TABLE EntryTickets (
    TicketID INT PRIMARY KEY IDENTITY(1,1),
    SaleDate DATE NOT NULL,
    Quantity INT NOT NULL
);

-- Create Districts table
CREATE TABLE Districts (
    DistrictID INT PRIMARY KEY IDENTITY(1,1),
    DistrictName NVARCHAR(100) NOT NULL
);

-- Create VehicleTypes table
CREATE TABLE VehicleTypes (
    VehicleTypeID INT PRIMARY KEY IDENTITY(1,1),
    TypeName NVARCHAR(50) NOT NULL
);

-- Create ParkedVehicles table
CREATE TABLE ParkedVehicles (
    ParkedVehicleID INT PRIMARY KEY IDENTITY(1,1),
    DistrictID INT FOREIGN KEY REFERENCES Districts(DistrictID),
    VehicleTypeID INT FOREIGN KEY REFERENCES VehicleTypes(VehicleTypeID),
    ParkingDate DATE NOT NULL,
    Quantity INT NOT NULL
);

-- Insert Vehicle Types
INSERT INTO VehicleTypes (TypeName) VALUES 
('Bike'), 
('Car'), 
('Bus');

-- Insert Districts
INSERT INTO Districts (DistrictName) VALUES 
('Central'), 
('North'), 
('South');

-- Insert Entry Tickets
INSERT INTO EntryTickets (SaleDate, Quantity) VALUES
('2025-07-13', 120),
('2025-07-14', 150),
('2025-07-15', 130);

-- Insert Parked Vehicles
-- Central
INSERT INTO ParkedVehicles VALUES (1, 1, '2025-07-15', 40);
INSERT INTO ParkedVehicles VALUES (1, 2, '2025-07-15', 60);
INSERT INTO ParkedVehicles VALUES (1, 3, '2025-07-15', 10);

-- North
INSERT INTO ParkedVehicles VALUES (2, 1, '2025-07-15', 30);
INSERT INTO ParkedVehicles VALUES (2, 2, '2025-07-15', 50);
INSERT INTO ParkedVehicles VALUES (2, 3, '2025-07-15', 5);

-- South
INSERT INTO ParkedVehicles VALUES (3, 1, '2025-07-15', 25);
INSERT INTO ParkedVehicles VALUES (3, 2, '2025-07-15', 70);
INSERT INTO ParkedVehicles VALUES (3, 3, '2025-07-15', 8);

-- Example Query 1: Tickets sold per day
SELECT SaleDate, SUM(Quantity) AS TotalTickets FROM EntryTickets GROUP BY SaleDate;

-- Example Query 2: Cars per district
SELECT d.DistrictName, SUM(pv.Quantity) AS TotalCars FROM ParkedVehicles pv
JOIN Districts d ON pv.DistrictID = d.DistrictID
WHERE pv.VehicleTypeID = 2 GROUP BY d.DistrictName;

-- Example Query 3: Vehicle breakdown by district
SELECT d.DistrictName, vt.TypeName AS VehicleType, SUM(pv.Quantity) AS Total
FROM ParkedVehicles pv
JOIN Districts d ON pv.DistrictID = d.DistrictID
JOIN VehicleTypes vt ON pv.VehicleTypeID = vt.VehicleTypeID
GROUP BY d.DistrictName, vt.TypeName ORDER BY d.DistrictName, vt.TypeName;
