-- SQL queries for e-commerce database

-- Retrieve all products with their categories
SELECT p.Id, p.Name AS ProductName, p.Description, p.Price, c.Name AS CategoryName
FROM Products p
JOIN Categories c ON p.CategoryId = c.Id;

-- Retrieve all orders with customer details
SELECT o.Id AS OrderId, c.Name AS CustomerName, o.OrderDate, o.TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerId = c.Id;

-- Retrieve total sales per product
SELECT p.Id, p.Name AS ProductName, SUM(oi.Quantity * oi.Price) AS TotalSales
FROM OrderItems oi
JOIN Products p ON oi.ProductId = p.Id
GROUP BY p.Id, p.Name;

-- Retrieve total orders per customer
SELECT c.Id AS CustomerId, c.Name AS CustomerName, COUNT(o.Id) AS TotalOrders
FROM Customers c
LEFT JOIN Orders o ON c.Id = o.CustomerId
GROUP BY c.Id, c.Name;

-- Retrieve products with no orders
SELECT p.Id, p.Name AS ProductName
FROM Products p
LEFT JOIN OrderItems oi ON p.Id = oi.ProductId
WHERE oi.Id IS NULL;