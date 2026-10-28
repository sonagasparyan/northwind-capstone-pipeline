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
