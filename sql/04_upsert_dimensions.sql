-- Script to upsert dimension tables

CREATE TABLE staging_products (
    product_code VARCHAR(50),
    product_name VARCHAR(200),
    category VARCHAR(100)
);


CREATE TABLE staging_customers (
    customer_id VARCHAR(50),
    customer_name VARCHAR(200),
    region VARCHAR(100)
);


CREATE TABLE staging_suppliers (
    supplier_id VARCHAR(50),
    supplier_name VARCHAR(200),
    country VARCHAR(100)
);


INSERT INTO DimProducts (product_code, product_name, category)
SELECT product_code, product_name, category
FROM staging_products
ON DUPLICATE KEY UPDATE
    product_name = VALUES(product_name),
    category = VALUES(category);


INSERT INTO DimCustomers (customer_id, customer_name, region)
SELECT customer_id, customer_name, region
FROM staging_customers
ON DUPLICATE KEY UPDATE
    customer_name = VALUES(customer_name),
    region = VALUES(region);


INSERT INTO DimSuppliers (supplier_id, supplier_name, country)
SELECT supplier_id, supplier_name, country
FROM staging_suppliers
ON DUPLICATE KEY UPDATE
    supplier_name = VALUES(supplier_name),
    country = VALUES(country);










