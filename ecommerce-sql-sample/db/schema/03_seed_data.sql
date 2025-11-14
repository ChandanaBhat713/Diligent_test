INSERT INTO Categories (Id, Name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home & Kitchen'),
(4, 'Books'),
(5, 'Toys');

INSERT INTO Products (Id, Name, Description, Price, CategoryId) VALUES
(1, 'Smartphone', 'Latest model smartphone with advanced features', 699.99, 1),
(2, 'Laptop', 'High-performance laptop for gaming and work', 1299.99, 1),
(3, 'T-shirt', 'Comfortable cotton t-shirt', 19.99, 2),
(4, 'Coffee Maker', 'Automatic coffee maker with programmable settings', 89.99, 3),
(5, 'Fiction Novel', 'Bestselling fiction novel', 14.99, 4),
(6, 'Action Figure', 'Collectible action figure from popular movie', 24.99, 5);

INSERT INTO Customers (Id, Name, Email, Address) VALUES
(1, 'John Doe', 'john.doe@example.com', '123 Elm St, Springfield, IL'),
(2, 'Jane Smith', 'jane.smith@example.com', '456 Oak St, Springfield, IL'),
(3, 'Alice Johnson', 'alice.johnson@example.com', '789 Pine St, Springfield, IL');

INSERT INTO Orders (Id, CustomerId, OrderDate, TotalAmount) VALUES
(1, 1, '2023-10-01', 719.98),
(2, 2, '2023-10-02', 19.99),
(3, 1, '2023-10-03', 89.99);

INSERT INTO OrderItems (Id, OrderId, ProductId, Quantity, Price) VALUES
(1, 1, 1, 1, 699.99),
(2, 1, 3, 1, 19.99),
(3, 2, 3, 1, 19.99),
(4, 3, 4, 1, 89.99);