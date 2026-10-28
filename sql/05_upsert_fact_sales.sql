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



INSERT INTO FactSales (
    date_key,
    product_key,
    customer_key,
    supplier_key,
    quantity,
    sales_amount
)
SELECT 
    d.date_key,
    p.product_key,
    c.customer_key,
    s.supplier_key,
    st.sold_quantity,
    st.sales_cost
FROM staging_sales st
JOIN DimDate d ON st.sales_date = d.full_date
JOIN DimProducts p ON st.product_code = p.product_code
JOIN DimCustomers c ON st.customer_id = c.customer_id
JOIN DimSuppliers s ON st.supplier_id = s.supplier_id;
