--data base creation
create database Ecommerce_Analytics
use
--tables creation
CREATE TABLE Products (
    StockCode VARCHAR(20) PRIMARY KEY,
    Description VARCHAR(255)
);

CREATE TABLE Orders (
    InvoiceNo VARCHAR(20) PRIMARY KEY,
    CustomerID INT,
    InvoiceDate DATETIME
);

CREATE TABLE Order_Items (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Revenue DECIMAL(12,2)
);

CREATE TABLE Customers (
    CustomerID VARCHAR(50),
    Country VARCHAR(100)
);
--adding bulk data into the related tables
BULK INSERT Customers
FROM "C:\Users\Surendra reddy\Downloads\online_retail.csv\customers.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

select count(*) from customers

BULK INSERT Products
FROM "C:\Users\Surendra reddy\Downloads\online_retail.csv\products.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

SELECT COUNT(*) FROM Products;

BULK INSERT Orders
FROM "C:\Users\Surendra reddy\Downloads\online_retail.csv\orders.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

select count(*) from orders

BULK INSERT Order_Items
FROM "C:\Users\Surendra reddy\Downloads\online_retail.csv\order_items.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);
--adding constraing to the tables for maintaning relationship between tables
ALTER TABLE Orders
ADD CONSTRAINT FK_Orders_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Order_Items
ADD CONSTRAINT FK_OrderItems_Orders
FOREIGN KEY (InvoiceNo)
REFERENCES Orders(InvoiceNo);

ALTER TABLE Order_Items
ADD CONSTRAINT FK_OrderItems_Products
FOREIGN KEY (StockCode)
REFERENCES Products(StockCode);

ALTER TABLE Customers
ADD CONSTRAINT PK_Customers PRIMARY KEY (CustomerID);

ALTER TABLE Customers
ALTER COLUMN CustomerID INT NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT PK_Customers PRIMARY KEY (CustomerID);

SELECT CustomerID, COUNT(*) AS cnt
FROM Customers
GROUP BY CustomerID
HAVING COUNT(*) > 1;

WITH CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY CustomerID) AS rn
    FROM Customers
)
DELETE FROM CTE WHERE rn > 1;

ALTER TABLE Customers
ADD CONSTRAINT PK_Customers PRIMARY KEY (CustomerID);

ALTER TABLE Orders
ADD CONSTRAINT FK_Orders_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Order_Items
ADD CONSTRAINT FK_OrderItems_Orders
FOREIGN KEY (InvoiceNo)
REFERENCES Orders(InvoiceNo);

ALTER TABLE Order_Items
ADD CONSTRAINT FK_OrderItems_Products
FOREIGN KEY (StockCode)
REFERENCES Products(StockCode);
--total revenue--Monthly Revenue Trend
SELECT SUM(Revenue) AS Total_Revenue
FROM Order_Items;

SELECT COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM Orders;

SELECT COUNT(DISTINCT CustomerID) AS Total_Customers
FROM Customers;

SELECT 
    FORMAT(InvoiceDate, 'yyyy-MM') AS Month,
    SUM(oi.Revenue) AS Monthly_Revenue
FROM Orders o
JOIN Order_Items oi ON o.InvoiceNo = oi.InvoiceNo
GROUP BY FORMAT(InvoiceDate, 'yyyy-MM')
ORDER BY Month;

SELECT TOP 10
    p.Description,
    SUM(oi.Revenue) AS Total_Revenue
FROM Order_Items oi
JOIN Products p ON oi.StockCode = p.StockCode
GROUP BY p.Description
ORDER BY Total_Revenue DESC;

SELECT TOP 10
    c.CustomerID,
    SUM(oi.Revenue) AS Lifetime_Value
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Order_Items oi ON o.InvoiceNo = oi.InvoiceNo
GROUP BY c.CustomerID
ORDER BY Lifetime_Value DESC;
--repeat rate
SELECT 
    COUNT(*) AS Repeat_Customers
FROM (
    SELECT CustomerID
    FROM Orders
    GROUP BY CustomerID
    HAVING COUNT(InvoiceNo) > 1
) AS sub;

SELECT COUNT(DISTINCT CustomerID) AS Total_Customers
FROM Orders;

SELECT 
    CAST(
        COUNT(*) * 100.0 /
        (SELECT COUNT(DISTINCT CustomerID) FROM Orders)
        AS DECIMAL(5,2)
    ) AS Repeat_Rate_Percentage
FROM (
    SELECT CustomerID
    FROM Orders
    GROUP BY CustomerID
    HAVING COUNT(InvoiceNo) > 1
) AS sub;

SELECT 
    c.CustomerID,
    SUM(oi.Revenue) AS Lifetime_Value,
    RANK() OVER (ORDER BY SUM(oi.Revenue) DESC) AS Revenue_Rank
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Order_Items oi ON o.InvoiceNo = oi.InvoiceNo
GROUP BY c.CustomerID
ORDER BY Revenue_Rank;
--Monthly Revenue Trend
WITH CustomerRevenue AS (
    SELECT 
        c.CustomerID,
        SUM(oi.Revenue) AS Lifetime_Value
    FROM Customers c
    JOIN Orders o ON c.CustomerID = o.CustomerID
    JOIN Order_Items oi ON o.InvoiceNo = oi.InvoiceNo
    GROUP BY c.CustomerID
)
SELECT 
    CustomerID,
    Lifetime_Value,
    CAST(
        Lifetime_Value * 100.0 /
        SUM(Lifetime_Value) OVER ()
        AS DECIMAL(6,2)
    ) AS Revenue_Percentage
FROM CustomerRevenue
ORDER BY Lifetime_Value DESC;


WITH LastPurchase AS (
    SELECT 
        CustomerID,
        MAX(InvoiceDate) AS Last_Order_Date
    FROM Orders
    GROUP BY CustomerID
)
SELECT 
    COUNT(*) AS Customers_At_Risk
FROM LastPurchase
WHERE DATEDIFF(DAY, Last_Order_Date, (SELECT MAX(InvoiceDate) FROM Orders)) > 90;

SELECT 
    SUM(Revenue) * 1.0 / COUNT(DISTINCT InvoiceNo) AS Avg_Order_Value
FROM Order_Items;

SELECT 
    COUNT(DISTINCT InvoiceNo) * 1.0 /
    COUNT(DISTINCT CustomerID) AS Orders_Per_Customer
FROM Orders;

SELECT 
    c.Country,
    SUM(oi.Revenue) AS Total_Revenue
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Order_Items oi ON o.InvoiceNo = oi.InvoiceNo
GROUP BY c.Country
ORDER BY Total_Revenue DESC;

WITH MonthlyRevenue AS (
    SELECT 
        FORMAT(o.InvoiceDate, 'yyyy-MM') AS Month,
        SUM(oi.Revenue) AS Revenue
    FROM Orders o
    JOIN Order_Items oi ON o.InvoiceNo = oi.InvoiceNo
    GROUP BY FORMAT(o.InvoiceDate, 'yyyy-MM')
)
SELECT 
    Month,
    Revenue,
    LAG(Revenue) OVER (ORDER BY Month) AS Previous_Month_Revenue,
    (Revenue - LAG(Revenue) OVER (ORDER BY Month)) * 100.0 /
    LAG(Revenue) OVER (ORDER BY Month) AS Growth_Percentage
FROM MonthlyRevenue;

WITH CustomerRevenue AS (
    SELECT 
        c.CustomerID,
        SUM(oi.Revenue) AS Lifetime_Value
    FROM Customers c
    JOIN Orders o ON c.CustomerID = o.CustomerID
    JOIN Order_Items oi ON o.InvoiceNo = oi.InvoiceNo
    GROUP BY c.CustomerID
)
SELECT 
    COUNT(*) AS High_Value_Customers
FROM CustomerRevenue
WHERE Lifetime_Value > 10000;

select @@SERVERNAME