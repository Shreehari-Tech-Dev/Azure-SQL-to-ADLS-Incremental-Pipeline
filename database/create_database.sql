-- 1. Create the database if it doesn't exist (On-Prem / Managed Instance)
-- Note: In Azure SQL Database, create the DB first, switch to it, and start from the CREATE TABLE blocks.
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'RetailOperationsDB')
BEGIN
    CREATE DATABASE RetailOperationsDB;
END
GO

USE RetailOperationsDB;
GO

-- 2. Create Customers table
IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customers
    (
        CustomerID   INT IDENTITY(1,1) PRIMARY KEY,
        FirstName    VARCHAR(50)  NOT NULL,
        LastName     VARCHAR(50)  NOT NULL,
        Email        VARCHAR(100) NULL,
        City         VARCHAR(50)  NULL,
        Country      VARCHAR(50)  NULL,
        CreatedDate  DATETIME2    DEFAULT SYSUTCDATETIME(),
        ModifiedDate DATETIME2    DEFAULT SYSUTCDATETIME()
    );
END
GO

-- 3. Create Products table
IF OBJECT_ID(N'dbo.Products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products
    (
        ProductID     INT IDENTITY(1,1) PRIMARY KEY,
        ProductName   VARCHAR(50)   NOT NULL,
        Category      VARCHAR(50)   NOT NULL,
        Price         DECIMAL(10,2) NOT NULL,
        StockQuantity INT           DEFAULT 0,
        CreatedDate   DATETIME2     DEFAULT SYSUTCDATETIME(),
        ModifiedDate  DATETIME2     DEFAULT SYSUTCDATETIME(),

        CONSTRAINT chk_Product_Price CHECK (Price >= 0),
        CONSTRAINT chk_Product_Stock CHECK (StockQuantity >= 0)
    );
END
GO

-- 4. Create Orders table
IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders
    (
        OrderID      INT IDENTITY(1,1) PRIMARY KEY,
        CustomerID   INT           NOT NULL,
        OrderDate    DATETIME2     DEFAULT SYSUTCDATETIME(),
        OrderStatus  VARCHAR(50)   NULL,
        TotalAmount  DECIMAL(12,2) NULL,
        CreatedDate  DATETIME2     DEFAULT SYSUTCDATETIME(),
        ModifiedDate DATETIME2     DEFAULT SYSUTCDATETIME(),

        CONSTRAINT fk_Orders_Customers
            FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID)
    );
END
GO

-- 5. Create OrderDetails table
IF OBJECT_ID(N'dbo.OrderDetails', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderDetails
    (
        OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
        OrderID       INT           NOT NULL,
        ProductID     INT           NOT NULL,
        Quantity      INT           NOT NULL,
        UnitPrice     DECIMAL(10,2) NOT NULL,
        CreatedDate   DATETIME2     DEFAULT SYSUTCDATETIME(),
        ModifiedDate  DATETIME2     DEFAULT SYSUTCDATETIME(),

        CONSTRAINT FK_OrderDetails_Orders
            FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID),

        CONSTRAINT FK_OrderDetails_Products
            FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID),

        CONSTRAINT CHK_OrderDetails_Quantity CHECK (Quantity > 0)
    );
END
GO

-- 6. Create WatermarkControl table
IF OBJECT_ID(N'dbo.WatermarkControl', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.WatermarkControl
    (
        TableName          VARCHAR(100) PRIMARY KEY,
        LastWatermarkValue DATETIME2    NULL,
        LastOrderDate      DATETIME2    NULL,
        LoadStatus         VARCHAR(30)  DEFAULT 'NOT_STARTED'
    );
END
GO
