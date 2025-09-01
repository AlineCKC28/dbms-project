-- ===========================================
-- Assignment: Database Design and Normalization
-- File: answers.sql
-- ===========================================

-- 1️⃣ Achieving 1NF (First Normal Form)
-- The original ProductDetail table violates 1NF because the 'Products' column contains multiple values.
-- We transform it so that each row represents a single product for an order.

-- Create a normalized table for 1NF
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

-- Insert individual product records
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- 2️⃣ Achieving 2NF (Second Normal Form)
-- The original OrderDetails table violates 2NF because CustomerName depends only on OrderID (partial dependency).
-- We split the table into Orders and OrderItems to remove partial dependency.

-- Create Orders table (OrderID is primary key, CustomerName depends only on OrderID)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Insert orders
INSERT INTO Orders (OrderID, CustomerName) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Create OrderItems table (OrderID + Product as composite primary key, Quantity depends on both)
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product)
);

-- Insert order items
INSERT INTO OrderItems (OrderID, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);
