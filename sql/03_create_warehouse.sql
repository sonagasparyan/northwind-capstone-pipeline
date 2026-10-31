-- Script to create warehouse star schema (FactSales + Dimensions)

CREATE DATABASE IF NOT EXISTS dw;

USE dw;

-- 1. CUSTOMER DIMENSION

CREATE TABLE IF NOT EXISTS dim_customers (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    company_name VARCHAR(100),
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    city VARCHAR(100),
    region VARCHAR(100),
    country VARCHAR(100),
    UNIQUE KEY uq_customer_id (customer_id)
) ENGINE=InnoDB;


-- 2. PRODUCT DIMENSION
-- Flattened product, category and supplier attributes

CREATE TABLE IF NOT EXISTS dim_products (
    product_key INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    product_name VARCHAR(100),
    category_id INT,
    category_name VARCHAR(100),
    supplier_id INT,
    supplier_name VARCHAR(100),
    supplier_country VARCHAR(100),
    quantity_per_unit VARCHAR(100),
    current_unit_price DECIMAL(12,2),
    discontinued BOOLEAN,
    UNIQUE KEY uq_product_id (product_id)
) ENGINE=InnoDB;


-- 3. EMPLOYEE DIMENSION

CREATE TABLE IF NOT EXISTS dim_employees (
    employee_key INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    job_title VARCHAR(100),
    city VARCHAR(100),
    region VARCHAR(100),
    country VARCHAR(100),
    UNIQUE KEY uq_employee_id (employee_id)
) ENGINE=InnoDB;


-- 4. SHIPPER DIMENSION

CREATE TABLE IF NOT EXISTS dim_shippers (
    shipper_key INT AUTO_INCREMENT PRIMARY KEY,
    shipper_id INT NOT NULL,
    company_name VARCHAR(100),
    phone VARCHAR(50),
    UNIQUE KEY uq_shipper_id (shipper_id)
) ENGINE=InnoDB;


-- 5. DATE DIMENSION
-- YYYYMMDD date key, including extended calendar attributes

CREATE TABLE IF NOT EXISTS dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL,
    year_number SMALLINT,
    quarter_number TINYINT,
    month_number TINYINT,
    month_name VARCHAR(20),
    day_number TINYINT,
    day_of_week TINYINT,
    day_name VARCHAR(20),
    day_of_year SMALLINT,
    week_number TINYINT,
    iso_week_number TINYINT,
    is_weekend BOOLEAN,
    is_month_start BOOLEAN,
    is_month_end BOOLEAN,
    is_quarter_start BOOLEAN,
    is_quarter_end BOOLEAN,
    is_year_start BOOLEAN,
    is_year_end BOOLEAN,
    UNIQUE KEY uq_full_date (full_date)
) ENGINE=InnoDB;


-- 6. SALES FACT TABLE
-- Each row represents one product in one order.

CREATE TABLE IF NOT EXISTS fact_sales (
    sales_key BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- Source business identifiers
    order_id INT NOT NULL,
    product_id INT NOT NULL,

    -- Dimension surrogate keys
    date_key INT NOT NULL,
    product_key INT NOT NULL,
    customer_key INT,
    employee_key INT,
    shipper_key INT,

    -- Sales measures
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    discount_rate DECIMAL(8,4) NOT NULL DEFAULT 0,
    gross_sales DECIMAL(18,2),
    discount_amount DECIMAL(18,2),
    net_sales DECIMAL(18,2),

    -- Order-level freight is stored separately
    -- to avoid duplicating it across order lines.
    allocated_freight DECIMAL(18,2),

    UNIQUE KEY uq_order_product (order_id, product_id),

    CONSTRAINT fk_sales_date
        FOREIGN KEY (date_key)
        REFERENCES dim_date(date_key),

    CONSTRAINT fk_sales_product
        FOREIGN KEY (product_key)
        REFERENCES dim_products(product_key),

    CONSTRAINT fk_sales_customer
        FOREIGN KEY (customer_key)
        REFERENCES dim_customers(customer_key),

    CONSTRAINT fk_sales_employee
        FOREIGN KEY (employee_key)
        REFERENCES dim_employees(employee_key),

    CONSTRAINT fk_sales_shipper
        FOREIGN KEY (shipper_key)
        REFERENCES dim_shippers(shipper_key)
) ENGINE=InnoDB;










