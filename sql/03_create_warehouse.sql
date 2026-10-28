-- Script to create warehouse star schema (FactSales + Dimensions)

CREATE TABLE DimProducts (
    product_key INT PRIMARY KEY AUTO_INCREMENT,   -- surrogate key
    product_code VARCHAR(50) UNIQUE,        -- natural key
    product_name VARCHAR(200),
    category VARCHAR(100),
    subcategory VARCHAR(100)
);


CREATE TABLE DimCustomers (
    customer_key INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(50) UNIQUE,
    customer_name VARCHAR(200),
    region VARCHAR(100),
    country VARCHAR(100)
);


CREATE TABLE DimSuppliers (
    supplier_key INT PRIMARY KEY AUTO_INCREMENT,
    supplier_id VARCHAR(50) UNIQUE,
    supplier_name VARCHAR(200),
    country VARCHAR(100)
);


CREATE TABLE DimDate (
    date_key INT PRIMARY KEY AUTO_INCREMENT,   -- surrogate key (YYYYMMDD format)
    full_date DATE,
    year INT,
    month INT,
    day INT,
    weekday VARCHAR(20),
    quarter INT
);


CREATE TABLE FactSales (
    sales_key INT PRIMARY KEY AUTO_INCREMENT,
    date_key INT,
    product_key INT,
    customer_key INT,
    supplier_key INT,
    quantity INT,
    sales_amount DECIMAL(18,2),
    discount DECIMAL(18,2),
    shipping_cost DECIMAL(18,2),
    FOREIGN KEY (date_key) REFERENCES DimDate(date_key),
    FOREIGN KEY (product_key) REFERENCES DimProducts(product_key),
    FOREIGN KEY (customer_key) REFERENCES DimCustomers(customer_key),
    FOREIGN KEY (supplier_key) REFERENCES DimSuppliers(supplier_key)
);










