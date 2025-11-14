CREATE INDEX IDX_Products_Name ON Products (Name);
CREATE INDEX IDX_Categories_Name ON Categories (Name);
CREATE INDEX IDX_Customers_Email ON Customers (Email);
CREATE INDEX IDX_Orders_CustomerId ON Orders (CustomerId);
CREATE INDEX IDX_OrderItems_OrderId ON OrderItems (OrderId);
CREATE INDEX IDX_OrderItems_ProductId ON OrderItems (ProductId);