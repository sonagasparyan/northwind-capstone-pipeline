USE dw;

INSERT INTO dw.fact_sales (
    order_id,
    product_id,
    date_key,
    product_key,
    customer_key,
    employee_key,
    shipper_key,
    quantity,
    unit_price,
    discount_rate,
    gross_sales,
    discount_amount,
    net_sales,
    allocated_freight
)
SELECT
    od.orderID,
    od.productID,
    d.date_key,
    p.product_key,
    c.customer_key,
    e.employee_key,
    s.shipper_key,

    od.quantity,
    ROUND(od.unitPrice, 2),
    od.discount,

    ROUND(
        od.unitPrice * od.quantity,
        2
    ) AS gross_sales,

    ROUND(
        od.unitPrice * od.quantity * od.discount,
        2
    ) AS discount_amount,

    ROUND(
        od.unitPrice * od.quantity * (1 - od.discount),
        2
    ) AS net_sales,

    ROUND(
        COALESCE(o.freight, 0) *
        od.quantity /
        NULLIF(
            SUM(od.quantity) OVER (
                PARTITION BY od.orderID
            ),
            0
        ),
        2
    ) AS allocated_freight

FROM stg.order_details AS od

INNER JOIN stg.orders AS o
    ON od.orderID = o.orderID

INNER JOIN dw.dim_products AS p
    ON od.productID = p.product_id

INNER JOIN dw.dim_date AS d
    ON d.full_date = CAST(
        LEFT(o.orderDate, 10) AS DATE
    )

LEFT JOIN dw.dim_customers AS c
    ON o.customerID = c.customer_id

LEFT JOIN dw.dim_employees AS e
    ON o.employeeID = e.employee_id

LEFT JOIN dw.dim_shippers AS s
    ON o.shipVia = s.shipper_id

WHERE od.orderID IS NOT NULL
  AND od.productID IS NOT NULL
  AND od.quantity IS NOT NULL
  AND od.unitPrice IS NOT NULL

ON DUPLICATE KEY UPDATE
    date_key = VALUES(date_key),
    product_key = VALUES(product_key),
    customer_key = VALUES(customer_key),
    employee_key = VALUES(employee_key),
    shipper_key = VALUES(shipper_key),
    quantity = VALUES(quantity),
    unit_price = VALUES(unit_price),
    discount_rate = VALUES(discount_rate),
    gross_sales = VALUES(gross_sales),
    discount_amount = VALUES(discount_amount),
    net_sales = VALUES(net_sales),
    allocated_freight = VALUES(allocated_freight);