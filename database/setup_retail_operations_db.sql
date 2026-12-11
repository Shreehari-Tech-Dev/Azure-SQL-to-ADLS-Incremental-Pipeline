-- ============================================================================
-- 1. CREATE DATABASE & SWITCH CONTEXT
-- Note: For Azure SQL Database, create RetailOperationsDB first, connect to 
-- it directly, and run from Section 2 onward.
-- ============================================================================
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'RetailOperationsDB')
BEGIN
    CREATE DATABASE RetailOperationsDB;
END
GO

USE RetailOperationsDB;
GO

-- ============================================================================
-- 2. CREATE SOURCE & CONTROL TABLES
-- ============================================================================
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

-- ============================================================================
-- 3. SEED WATERMARK CONTROL TABLE
-- ============================================================================
INSERT INTO dbo.WatermarkControl (TableName, LastWatermarkValue, LastOrderDate, LoadStatus)
SELECT v.TableName, v.LastWatermarkValue, v.LastOrderDate, v.LoadStatus
FROM (VALUES
    ('Customers',    NULL, NULL, 'NOT_STARTED'),
    ('Products',     NULL, NULL, 'NOT_STARTED'),
    ('Orders',       NULL, NULL, 'NOT_STARTED'),
    ('OrderDetails', NULL, NULL, 'NOT_STARTED')
) AS v(TableName, LastWatermarkValue, LastOrderDate, LoadStatus)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.WatermarkControl w WHERE w.TableName = v.TableName
);
GO

-- ============================================================================
-- 4. INSERT SAMPLE DATA (Guarded to prevent duplicate rows on re-runs)
-- ============================================================================
IF NOT EXISTS (SELECT 1 FROM dbo.Customers)
BEGIN
    INSERT INTO dbo.Customers (FirstName, LastName, Email, City, Country)
    VALUES
    ('Rahul',  'Sharma', 'rahul@gmail.com',  'Bangalore', 'India'),
    ('Amit',   'Kumar',  'amit@gmail.com',   'Chennai',   'India'),
    ('Priya',  'Reddy',  'priya@gmail.com',  'Hyderabad', 'India'),
    ('Sneha',  'Patel',  'sneha@gmail.com',  'Mumbai',    'India'),
    ('Arjun',  'Mehta',  'arjun@gmail.com',  'Pune',      'India'),
    ('Kiran',  'Rao',    'kiran@gmail.com',  'Mysore',    'India'),
    ('David',  'Wilson', 'david@gmail.com',  'London',    'UK'),
    ('John',   'Smith',  'john@gmail.com',   'New York',  'USA'),
    ('Ananya', 'Das',    'ananya@gmail.com', 'Kolkata',   'India'),
    ('Vikram', 'Singh',  'vikram@gmail.com', 'Delhi',     'India');
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Products)
BEGIN
    INSERT INTO dbo.Products (ProductName, Category, Price, StockQuantity)
    VALUES
    ('Laptop',       'Electronics', 65000, 50),
    ('Smartphone',   'Electronics', 25000, 100),
    ('Keyboard',     'Accessories', 1500,  200),
    ('Mouse',        'Accessories', 800,   150),
    ('Monitor',      'Electronics', 18000, 40),
    ('Office Chair', 'Furniture',   8500,  30),
    ('Desk',         'Furniture',   12000, 25),
    ('Headphones',   'Accessories', 2500,  80),
    ('Tablet',       'Electronics', 30000, 45),
    ('Printer',      'Electronics', 15000, 20);
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Orders)
BEGIN
    INSERT INTO dbo.Orders (CustomerID, OrderDate, OrderStatus, TotalAmount)
    VALUES
    (1,  '2026-12-01', 'Completed',  66500),
    (2,  '2026-12-02', 'Pending',    25000),
    (3,  '2026-12-03', 'Completed',  18000),
    (4,  '2026-12-04', 'Processing', 8500),
    (5,  '2026-12-05', 'Completed',  12000),
    (6,  '2026-12-06', 'Pending',    30000),
    (7,  '2026-12-07', 'Completed',  15000),
    (8,  '2026-12-08', 'Cancelled',  2500),
    (9,  '2026-12-09', 'Completed',  65000),
    (10, '2026-12-10', 'Processing', 18000);
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.OrderDetails)
BEGIN
    INSERT INTO dbo.OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
    VALUES
    (1,  1, 1, 65000),
    (1,  3, 1, 1500),
    (2,  2, 1, 25000),
    (3,  5, 1, 18000),
    (4,  6, 1, 8500),
    (5,  7, 1, 12000),
    (6,  9, 1, 30000),
    (7, 10, 1, 15000),
    (8,  8, 1, 2500),
    (9,  1, 1, 65000),
    (10, 5, 1, 18000);
END
GO
