{{
    config(
        materialized='table'
    )
}}

WITH product_sales AS (

    SELECT
        product_hk,
        COUNT(DISTINCT order_hk) AS total_orders,
        COUNT(DISTINCT customer_hk) AS total_customers,
        SUM(quantity) AS total_quantity_sold,
        SUM(sales_amount) AS total_sales,
        MIN(order_date) AS first_sale_date,
        MAX(order_date) AS latest_sale_date

    FROM {{ ref('fact__sales') }}

    GROUP BY product_hk

)

SELECT
    p.product_hk,
    p.product_nk,
    p.product_id,
    p.product_name,
    p.category,
    p.unit_price AS current_unit_price,

    COALESCE(s.total_orders, 0) AS total_orders,
    COALESCE(s.total_customers, 0) AS total_customers,
    COALESCE(s.total_quantity_sold, 0) AS total_quantity_sold,
    COALESCE(s.total_sales, 0) AS total_sales,

    CAST(
        s.total_sales / NULLIF(s.total_quantity_sold, 0)
        AS DECIMAL(18, 2)
    ) AS average_selling_price,

    s.first_sale_date,
    s.latest_sale_date,

    p.source_system,

    CAST(SYSUTCDATETIME() AS DATETIME2(3)) AS meta__loaded_at

FROM {{ ref('dim__product') }} AS p

LEFT JOIN product_sales AS s
    ON p.product_hk = s.product_hk