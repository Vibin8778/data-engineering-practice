{{
    config(
        materialized='table'
    )
}}

WITH monthly_sales AS (

    SELECT
        DATEFROMPARTS(
            YEAR(order_date),
            MONTH(order_date),
            1
        ) AS sales_month,

        COUNT(DISTINCT order_hk) AS total_orders,
        COUNT(DISTINCT customer_hk) AS total_customers,
        COUNT(DISTINCT product_hk) AS total_products,
        SUM(quantity) AS total_quantity,
        SUM(sales_amount) AS total_sales

    FROM {{ ref('fact__sales') }}

    GROUP BY
        DATEFROMPARTS(
            YEAR(order_date),
            MONTH(order_date),
            1
        )

),

monthly_comparison AS (

    SELECT
        c.*,
        p.total_sales AS previous_month_sales

    FROM monthly_sales AS c

    LEFT JOIN monthly_sales AS p
        ON p.sales_month = DATEADD(MONTH, -1, c.sales_month)

)

SELECT
    sales_month,
    YEAR(sales_month) AS sales_year,
    MONTH(sales_month) AS month_number,
    DATENAME(MONTH, sales_month) AS month_name,

    total_orders,
    total_customers,
    total_products,
    total_quantity,
    total_sales,
    previous_month_sales,

    total_sales - previous_month_sales AS sales_growth_amount,

    CAST(
        (total_sales - previous_month_sales) * 100.0
        / NULLIF(previous_month_sales, 0)
        AS DECIMAL(18, 2)
    ) AS sales_growth_percentage,

    CAST(
        total_sales / NULLIF(total_orders, 0)
        AS DECIMAL(18, 2)
    ) AS average_order_value,

    CAST(SYSUTCDATETIME() AS DATETIME2(3)) AS meta__loaded_at

FROM monthly_comparison