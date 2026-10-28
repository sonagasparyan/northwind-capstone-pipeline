-- Script to upsert fact sales table

CREATE TABLE staging_sales (
    sales_id INT,
    sales_date DATE,
    product_code VARCHAR(50),
    customer_id VARCHAR(50),
    supplier_id VARCHAR(50),
    sold_quantity INT,
    sales_cost DECIMAL(10,2)
);
