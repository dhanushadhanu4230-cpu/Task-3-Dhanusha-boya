SHOW GLOBAL VARIABLES LIKE 'local_infile';
USE data_analytics_project3;

LOAD DATA LOCAL INFILE 'D:/Dhanusha personal/Project3_Working.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
USE data_analytics_project3;
LOAD DATA LOCAL INFILE 'D:/Dhanusha personal/Project3_Working.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM orders;
USE data_analytics_project3;

LOAD DATA LOCAL INFILE 'D:/Dhanusha personal/Project3_Working_New.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM orders;
SELECT * FROM orders
LIMIT 10;
SELECT COUNT(OrderID) AS Total_Orders
FROM orders;
DESCRIBE orders;
ALTER TABLE orders
CHANGE COLUMN `ï»¿OrderID` OrderID TEXT;
SELECT COUNT(OrderID) AS Total_Orders
FROM orders;
SELECT SUM(TotalPrice) AS Total_Sales
FROM orders;
SELECT AVG(TotalPrice) AS Average_Order_Value
FROM orders;
SELECT SUM(Quantity) AS Total_Quantity_Sold
FROM orders;
SELECT OrderStatus, COUNT(*) AS Total_Orders
FROM orders
GROUP BY OrderStatus;
SELECT Product, SUM(TotalPrice) AS Total_Sales
FROM orders
GROUP BY Product
ORDER BY Total_Sales DESC;
SELECT PaymentMethod, SUM(TotalPrice) AS Total_Sales
FROM orders
GROUP BY PaymentMethod
ORDER BY Total_Sales DESC;
SELECT PaymentMethod, AVG(TotalPrice) AS Average_Order_Value
FROM orders
GROUP BY PaymentMethod
ORDER BY Average_Order_Value DESC;
SELECT
    MONTH(Date) AS Sales_Month,
    SUM(TotalPrice) AS Monthly_Sales
FROM orders
GROUP BY MONTH(Date)
ORDER BY Sales_Month;
SELECT OrderID, Product, TotalPrice
FROM orders
WHERE TotalPrice > 2000
ORDER BY TotalPrice DESC;
SELECT Product, SUM(TotalPrice) AS Total_Sales
FROM orders
GROUP BY Product
HAVING SUM(TotalPrice) > 180000
ORDER BY Total_Sales DESC;
SELECT OrderID, Product, TotalPrice
FROM orders
ORDER BY TotalPrice DESC
LIMIT 5;
