CREATE DATABASE db;
SHOW DATABASES;
USE db;
CREATE TABLE online_retail (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description TEXT,
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice DECIMAL(10, 2),
    CustomerID INT,
    Country VARCHAR(50)
);
SELECT 
    Country,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Sales
FROM online_retail
GROUP BY Country
ORDER BY Total_Sales DESC;
SELECT 
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Monthly_Revenue
FROM online_retail
GROUP BY Month
ORDER BY Month;
SELECT 
    CustomerID,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Spent
FROM online_retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Spent DESC
LIMIT 10;
WITH monthly_sales AS (
    SELECT 
        Description,
        DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
        SUM(Quantity * UnitPrice) AS Total_Sales
    FROM online_retail
    GROUP BY Description, Month
)
SELECT *
FROM (
    SELECT 
        Description,
        Month,
        Total_Sales,
        RANK() OVER (PARTITION BY Month ORDER BY Total_Sales DESC) AS `rank`
    FROM monthly_sales
) ranked
WHERE `rank` <= 5;
