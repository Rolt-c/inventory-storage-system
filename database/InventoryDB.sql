-- ========================================================
-- Project: Inventory Storage System (نظام إدارة المخازن)
-- Database Script for Microsoft SQL Server
-- ========================================================

CREATE DATABASE InventoryDB;
GO

USE InventoryDB;
GO

-- 1. Categories Table
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255),
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 2. Suppliers Table
CREATE TABLE Suppliers (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName NVARCHAR(150) NOT NULL,
    ContactPerson NVARCHAR(100),
    Phone NVARCHAR(50),
    Email NVARCHAR(100),
    Address NVARCHAR(255),
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 3. Products Table
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(150) NOT NULL,
    CategoryID INT FOREIGN KEY REFERENCES Categories(CategoryID),
    SupplierID INT FOREIGN KEY REFERENCES Suppliers(SupplierID),
    UnitPrice DECIMAL(18,2) NOT NULL,
    UnitsInStock INT NOT NULL,
    ReorderLevel INT DEFAULT 10,
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 4. Users Table (Membership & Roles)
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    Email NVARCHAR(150) NOT NULL,
    Role NVARCHAR(50) DEFAULT 'Staff', -- Admin, Manager, Staff
    IsActive BIT DEFAULT 1,
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- 5. Inventory Transactions (Stock In/Out)
CREATE TABLE Transactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    UserID INT FOREIGN KEY REFERENCES Users(UserID),
    Quantity INT NOT NULL,
    TransactionType NVARCHAR(20) NOT NULL, -- 'IN' or 'OUT'
    TransactionDate DATETIME DEFAULT GETDATE(),
    Notes NVARCHAR(255)
);
GO

-- ========================================================
-- INDEXES
-- ========================================================
CREATE INDEX IX_Products_Name ON Products(ProductName);
CREATE INDEX IX_Transactions_Date ON Transactions(TransactionDate);
GO

-- ========================================================
-- STORED PROCEDURES (CRUD Operations)
-- ========================================================

-- Categories CRUD
CREATE PROCEDURE sp_InsertCategory
    @CategoryName NVARCHAR(100),
    @Description NVARCHAR(255)
AS
BEGIN
    INSERT INTO Categories (CategoryName, Description) VALUES (@CategoryName, @Description);
END;
GO

CREATE PROCEDURE sp_UpdateCategory
    @CategoryID INT,
    @CategoryName NVARCHAR(100),
    @Description NVARCHAR(255)
AS
BEGIN
    UPDATE Categories SET CategoryName = @CategoryName, Description = @Description WHERE CategoryID = @CategoryID;
END;
GO

CREATE PROCEDURE sp_DeleteCategory
    @CategoryID INT
AS
BEGIN
    DELETE FROM Categories WHERE CategoryID = @CategoryID;
END;
GO

CREATE PROCEDURE sp_SelectCategories
AS
BEGIN
    SELECT * FROM Categories;
END;
GO

-- Products CRUD
CREATE PROCEDURE sp_InsertProduct
    @ProductName NVARCHAR(150),
    @CategoryID INT,
    @SupplierID INT,
    @UnitPrice DECIMAL(18,2),
    @UnitsInStock INT,
    @ReorderLevel INT
AS
BEGIN
    INSERT INTO Products (ProductName, CategoryID, SupplierID, UnitPrice, UnitsInStock, ReorderLevel)
    VALUES (@ProductName, @CategoryID, @SupplierID, @UnitPrice, @UnitsInStock, @ReorderLevel);
END;
GO

CREATE PROCEDURE sp_UpdateProduct
    @ProductID INT,
    @ProductName NVARCHAR(150),
    @CategoryID INT,
    @SupplierID INT,
    @UnitPrice DECIMAL(18,2),
    @UnitsInStock INT,
    @ReorderLevel INT
AS
BEGIN
    UPDATE Products 
    SET ProductName = @ProductName, CategoryID = @CategoryID, SupplierID = @SupplierID, 
        UnitPrice = @UnitPrice, UnitsInStock = @UnitsInStock, ReorderLevel = @ReorderLevel
    WHERE ProductID = @ProductID;
END;
GO

CREATE PROCEDURE sp_DeleteProduct
    @ProductID INT
AS
BEGIN
    DELETE FROM Products WHERE ProductID = @ProductID;
END;
GO

CREATE PROCEDURE sp_SelectProducts
AS
BEGIN
    SELECT p.*, c.CategoryName, s.SupplierName 
    FROM Products p
    INNER JOIN Categories c ON p.CategoryID = c.CategoryID
    INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID;
END;
GO

-- ========================================================
-- TRIGGERS
-- ========================================================
-- Trigger to log or prevent negative stock
CREATE TRIGGER trg_CheckStock
ON Products
AFTER UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE UnitsInStock < 0)
    BEGIN
        RAISERROR('Error: Stock cannot be negative!', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
GO

-- Insert default admin user (Password: Admin@123)
INSERT INTO Users (Username, PasswordHash, Email, Role) 
VALUES ('alwaleed', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c9c', 'alwaleed@inventory.com', 'Admin');
GO
