-- Հաշվում ենք ամսական հասույթը, պատվերների քանակը և պատվերի միջին արժեքը։

SELECT
    DATE_FORMAT(d.full_date, '%Y-%m') AS sales_month,
    ROUND(SUM(f.net_sales), 2) AS monthly_revenue,
    COUNT(DISTINCT f.order_id) AS total_orders,
    ROUND(
        SUM(f.net_sales) / COUNT(DISTINCT f.order_id),
        2
    ) AS avg_order_value
FROM dw.fact_sales AS f
JOIN dw.dim_date AS d
    ON f.date_key = d.date_key
GROUP BY DATE_FORMAT(d.full_date, '%Y-%m')
ORDER BY sales_month;

-- Գտնում ենք ամենամեծ զուտ հասույթ ապահոված 10 հաճախորդներին։

SELECT
    c.customer_id,
    c.company_name,
    ROUND(SUM(f.net_sales), 2) AS total_revenue,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM dw.fact_sales AS f
JOIN dw.dim_customers AS c
    ON f.customer_key = c.customer_key
GROUP BY
    c.customer_id,
    c.company_name
ORDER BY total_revenue DESC
LIMIT 10;

-- Գտնում ենք ամենամեծ զուտ հասույթ ապահոված 10 ապրանքները։

SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(f.net_sales), 2) AS total_revenue,
    SUM(f.quantity) AS total_quantity,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM dw.fact_sales AS f
JOIN dw.dim_products AS p
    ON f.product_key = p.product_key
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_revenue DESC
LIMIT 10;

-- Հաշվում ենք յուրաքանչյուր աշխատակցի պատվերների քանակը, ընդհանուր հասույթը և պատվերի միջին արժեքը։

SELECT
    e.employee_id,
    ROUND(SUM(f.net_sales), 2) AS total_revenue,
    COUNT(DISTINCT f.order_id) AS total_orders,
    ROUND(
        SUM(f.net_sales) / COUNT(DISTINCT f.order_id),
        2
    ) AS avg_order_value
FROM dw.fact_sales AS f
JOIN dw.dim_employees AS e
    ON f.employee_key = e.employee_key
GROUP BY e.employee_id
ORDER BY total_revenue DESC;


-- Հաշվում ենք յուրաքանչյուր առաքման ընկերության պատվերների քանակը, ընդհանուր հասույթը և պատվերի միջին արժեքը։

SELECT
    s.shipper_id,
    ROUND(SUM(f.net_sales), 2) AS total_revenue,
    COUNT(DISTINCT f.order_id) AS total_orders,
    ROUND(
        SUM(f.net_sales) / COUNT(DISTINCT f.order_id),
        2
    ) AS avg_order_value
FROM dw.fact_sales AS f
JOIN dw.dim_shippers AS s
    ON f.shipper_key = s.shipper_key
GROUP BY s.shipper_id
ORDER BY total_revenue DESC;

-- Հաշվում ենք ամսական զուտ հասույթի փոփոխության տոկոսը նախորդ ամսվա համեմատ։

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(d.full_date, '%Y-%m') AS sales_month,
        ROUND(SUM(f.net_sales), 2) AS revenue
    FROM dw.fact_sales AS f
    JOIN dw.dim_date AS d
        ON f.date_key = d.date_key
    GROUP BY DATE_FORMAT(d.full_date, '%Y-%m')
),
revenue_comparison AS (
    SELECT
        sales_month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    sales_month,
    revenue,
    previous_month_revenue,
    ROUND(
        (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS mom_growth_pct
FROM revenue_comparison
ORDER BY sales_month;