-- Script to create staging tables
-- Orders
CREATE TABLE stg.orders (
    OrderID INT PRIMARY KEY,
    CustomerID NVARCHAR(10),
    EmployeeID INT,
    OrderDate DATE,
    RequiredDate DATE,
    ShippedDate DATE,
    ShipVia INT,
    Freight DECIMAL(10,2),
    ShipName NVARCHAR(40),
    ShipAddress NVARCHAR(60),
    ShipCity NVARCHAR(15),
    ShipRegion NVARCHAR(15),
    ShipPostalCode NVARCHAR(10),
    ShipCountry NVARCHAR(15)
);

-- Customers
CREATE TABLE stg.customers (
    CustomerID NVARCHAR(10) PRIMARY KEY,
    CompanyName NVARCHAR(40),
    ContactName NVARCHAR(30),
    ContactTitle NVARCHAR(30),
    Address NVARCHAR(60),
    City NVARCHAR(15),
    Region NVARCHAR(15),
    PostalCode NVARCHAR(10),
    Country NVARCHAR(15),
    Phone NVARCHAR(24),
    Fax NVARCHAR(24)
);

-- Products
CREATE TABLE stg.products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(40),
    SupplierID INT,
    CategoryID INT,
    QuantityPerUnit NVARCHAR(20),
    UnitPrice DECIMAL(10,2),
    UnitsInStock SMALLINT,
    UnitsOnOrder SMALLINT,
    ReorderLevel SMALLINT,
    Discontinued BIT
);

-- Categories
CREATE TABLE stg.categories (
    CategoryID INT PRIMARY KEY,
    CategoryName NVARCHAR(20),
    Description NVARCHAR(200),
    Picture VARBINARY(MAX)
);

-- Employee_territories
CREATE TABLE stg.employee_territories (
    EmployeeID INT NOT NULL,
    TerritoryID NVARCHAR(20) NOT NULL
    PRIMARY KEY (EmployeeID, TerritoryID)
);

-- Employees
CREATE TABLE stg.employees (
    EmployeeID INT PRIMARY KEY,
    LastName NVARCHAR(20),
    FirstName NVARCHAR(20),
    Title Nvarchar(40),
    TitleOfCourtesy NVARCHAR(30),
    BirthDate DATE,
    HireDate DATE,
    Address NVARCHAR(100),
    City NVARCHAR(20),
    Region NVARCHAR(20),
    PostalCode NVARCHAR(20),
    Country NVARCHAR(10),
    HomePhone NVARCHAR(30),
    Extension NVARCHAR(10),
    Photo VARBINARY(MAX),
    Notes NVARCHAR(MAX),
    ReportsTo INT,
    PhotoPath NVARCHAR(255)
);


-- Order_details
CREATE TABLE stg.order_details (
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    UnitPrice DECIMAL(10, 2),
    Quantity SMALLINT,
    Discount REAL,
    PRIMARY KEY(OrderID, ProductID)
  );


-- Regions
CREATE TABLE stg.regions (
    RegionID INT PRIMARY KEY,
    RegionDescription NVARCHAR(100)
  );


-- Shippers
CREATE TABLE stg.shippers (
    ShipperID INT PRIMARY KEY,
    CompanyName NVARCHAR(50), 
    Phone NVARCHAR(30)
  );


-- Suppliers
CREATE TABLE stg.suppliers (
  SupplierID INT PRIMARY KEY,
  CompanyName NVARCHAR(50),
  ContactName NVARCHAR(30), 
  ContactTitle NVARCHAR(50),
  Address NVARCHAR(60),
  City NVARCHAR(20),
  Region NVARCHAR(20),
  PostalCode NVARCHAR(20),
  Country NVARCHAR(20),
  Phone NVARCHAR(30),
  Fax NVARCHAR(30),
  HomePage NVARCHAR(MAX)
);


-- Territories
CREATE TABLE stg.territories (
  TerritoryID NVARCHAR(30) PRIMARY KEY,
  TerritoryDescription NVARCHAR(100),
  RegionID INT NOT NULL,
);


WITH RECURSIVE DateRange AS (
    SELECT DATE('2026-01-01') AS full_date
    UNION ALL
    SELECT full_date + INTERVAL 1 DAY
    FROM DateRange
    WHERE full_date < '2026-12-31'
)
INSERT INTO DimDate (full_date, year, month, day, weekday, quarter)
SELECT 
    full_date,
    YEAR(full_date),
    MONTH(full_date),
    DAY(full_date),
    DAYNAME(full_date),
    QUARTER(full_date)
FROM DateRange;

-- Լրացնենք լրացուցիչ հատկանիշներ
ALTER TABLE DimDate ADD COLUMN season VARCHAR(10);
ALTER TABLE DimDate ADD COLUMN fiscal_year VARCHAR(10);
ALTER TABLE DimDate ADD COLUMN week_of_year INT;

UPDATE DimDate
SET season = CASE 
    WHEN month IN (12,1,2) THEN 'Winter'
    WHEN month IN (3,4,5) THEN 'Spring'
    WHEN month IN (6,7,8) THEN 'Summer'
    WHEN month IN (9,10,11) THEN 'Autumn'
END,
fiscal_year = CASE 
    WHEN month >= 10 THEN CONCAT(year, '-', year+1)
    ELSE CONCAT(year-1, '-', year)
END,
week_of_year = WEEK(full_date);





