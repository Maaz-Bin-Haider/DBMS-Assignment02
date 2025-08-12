-- ==============================================
-- CarShowroomDB SQL Queries
-- Parts 1, 2, and 3
-- ==============================================

-- Part 1: Basic Aggregate Functions
-- 1. Total number of customers
SELECT COUNT(*) AS TotalCustomers
FROM Customers;

-- 2. Average sale price of all car sales
SELECT AVG(SalePrice) AS AverageSalePrice
FROM Sales;

-- 3. Most expensive car ever sold
SELECT MAX(SalePrice) AS MostExpensiveCarSold
FROM Sales;

-- 4. Total inventory count of all cars in the showroom
SELECT SUM(InventoryCount) AS TotalInventory
FROM Cars;

-- 5. Earliest and most recent sale dates
SELECT MIN(SaleDate) AS EarliestSaleDate,
       MAX(SaleDate) AS LatestSaleDate
FROM Sales;

-- ==============================================
-- Part 2: GROUP BY Exercises
-- ==============================================

-- 1. Group cars by brand and count how many models each brand has
SELECT Brand, COUNT(DISTINCT Model) AS ModelCount
FROM Cars
GROUP BY Brand;

-- 2. Calculate the total sales amount for each salesperson
SELECT s.SalespersonID, sp.Name, SUM(s.SalePrice) AS TotalSales
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY s.SalespersonID, sp.Name;

-- 3. Average sale price for each car model
SELECT c.Model, AVG(s.SalePrice) AS AverageSalePrice
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model;

-- 4. Average service cost for each service type
SELECT ServiceType, AVG(Cost) AS AverageServiceCost
FROM ServiceRecords
GROUP BY ServiceType;

-- 5. Count of cars by brand and color combination
SELECT Brand, Color, COUNT(*) AS CarCount
FROM Cars
GROUP BY Brand, Color;

-- ==============================================
-- Part 3: HAVING Clause Exercises
-- ==============================================

-- 1. Brands that offer more than five different car models
SELECT Brand, COUNT(DISTINCT Model) AS ModelCount
FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) > 5;

-- 2. Car models sold more than 10 times
SELECT c.Model, COUNT(s.SaleID) AS SaleCount
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(s.SaleID) > 10;

-- 3. Salespersons whose average sale price is greater than 50,000
SELECT sp.SalespersonID, sp.Name, AVG(s.SalePrice) AS AvgSalePrice
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.SalespersonID, sp.Name
HAVING AVG(s.SalePrice) > 50000;

-- 4. Months with more than 20 sales
SELECT DATE_FORMAT(SaleDate, '%Y-%m') AS SaleMonth, COUNT(*) AS SaleCount
FROM Sales
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m')
HAVING COUNT(*) > 20;

-- 5. Service types where the average cost is greater than 500
SELECT ServiceType, AVG(Cost) AS AverageCost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;
