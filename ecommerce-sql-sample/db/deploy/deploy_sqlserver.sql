USE [YourDatabaseName];

GO

-- Create the necessary tables for the e-commerce database
EXEC sp_executesql N'
CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(MAX),
    Price DECIMAL(18, 2) NOT NULL,
    CategoryId INT,
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id)
);

CREATE TABLE Customers (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Address NVARCHAR(255)
);

CREATE TABLE Orders (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CustomerId INT,
    OrderDate DATETIME NOT NULL DEFAULT GETDATE(),
    TotalAmount DECIMAL(18, 2) NOT NULL,
    FOREIGN KEY (CustomerId) REFERENCES Customers(Id)
);

CREATE TABLE OrderItems (
    Id INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT,
    ProductId INT,
    Quantity INT NOT NULL,
    Price DECIMAL(18, 2) NOT NULL,
    FOREIGN KEY (OrderId) REFERENCES Orders(Id),
    FOREIGN KEY (ProductId) REFERENCES Products(Id)
);
';

-- Seed data into the tables
EXEC sp_executesql N'
INSERT INTO Categories (Name) VALUES
(''Electronics''), 
(''Clothing''), 
(''Home & Kitchen'');

INSERT INTO Products (Name, Description, Price, CategoryId) VALUES
(''Smartphone'', ''Latest model smartphone'', 699.99, 1),
(''Laptop'', ''High-performance laptop'', 999.99, 1),
(''T-shirt'', ''Cotton t-shirt'', 19.99, 2),
(''Coffee Maker'', ''Automatic coffee maker'', 49.99, 3);

INSERT INTO Customers (Name, Email, Address) VALUES
(''John Doe'', ''john@example.com'', ''123 Elm St, Springfield, IL''),
(''Jane Smith'', ''jane@example.com'', ''456 Oak St, Springfield, IL'');

INSERT INTO Orders (CustomerId, TotalAmount) VALUES
(1, 719.98),
(2, 19.99);

INSERT INTO OrderItems (OrderId, ProductId, Quantity, Price) VALUES
(1, 1, 1, 699.99),
(1, 4, 1, 19.99),
(2, 3, 1, 19.99);
';