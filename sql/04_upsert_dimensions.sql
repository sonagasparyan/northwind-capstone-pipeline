USE dw;

-- 1. CUSTOMERS DIMENSION

INSERT INTO dw.dim_customers (
    customer_id,
    company_name,
    contact_name,
    contact_title,
    city,
    region,
    country
)
SELECT
    customerID,
    companyName,
    contactName,
    contactTitle,
    city,
    region,
    country
FROM stg.customers
WHERE customerID IS NOT NULL
ON DUPLICATE KEY UPDATE
    company_name = VALUES(company_name),
    contact_name = VALUES(contact_name),
    contact_title = VALUES(contact_title),
    city = VALUES(city),
    region = VALUES(region),
    country = VALUES(country);


-- 2. PRODUCTS DIMENSION
-- Products + Categories + Suppliers

INSERT INTO dw.dim_products (
    product_id,
    product_name,
    category_id,
    category_name,
    supplier_id,
    supplier_name,
    supplier_country,
    quantity_per_unit,
    current_unit_price,
    discontinued
)
SELECT
    p.productID,
    p.productName,
    p.categoryID,
    c.categoryName,
    p.supplierID,
    s.companyName,
    s.country,
    p.quantityPerUnit,
    p.unitPrice,
    p.discontinued
FROM stg.products AS p
LEFT JOIN stg.categories AS c
    ON p.categoryID = c.categoryID
LEFT JOIN stg.suppliers AS s
    ON p.supplierID = s.supplierID
WHERE p.productID IS NOT NULL
ON DUPLICATE KEY UPDATE
    product_name = VALUES(product_name),
    category_id = VALUES(category_id),
    category_name = VALUES(category_name),
    supplier_id = VALUES(supplier_id),
    supplier_name = VALUES(supplier_name),
    supplier_country = VALUES(supplier_country),
    quantity_per_unit = VALUES(quantity_per_unit),
    current_unit_price = VALUES(current_unit_price),
    discontinued = VALUES(discontinued);


-- 3. EMPLOYEES DIMENSION

INSERT INTO dw.dim_employees (
    employee_id,
    first_name,
    last_name,
    job_title,
    city,
    region,
    country
)
SELECT
    employeeID,
    firstName,
    lastName,
    title,
    city,
    region,
    country
FROM stg.employees
WHERE employeeID IS NOT NULL
ON DUPLICATE KEY UPDATE
    first_name = VALUES(first_name),
    last_name = VALUES(last_name),
    job_title = VALUES(job_title),
    city = VALUES(city),
    region = VALUES(region),
    country = VALUES(country);


-- 4. SHIPPERS DIMENSION

INSERT INTO dw.dim_shippers (
    shipper_id,
    company_name,
    phone
)
SELECT
    shipperID,
    companyName,
    phone
FROM stg.shippers
WHERE shipperID IS NOT NULL
ON DUPLICATE KEY UPDATE
    company_name = VALUES(company_name),
    phone = VALUES(phone);