{{
    config(
        materialized='table'
    )
}}

WITH sales AS (

    SELECT
        customer_hk,
        COUNT(DISTINCT order_hk) AS total_orders,
        SUM(quantity) AS total_quantity,
        SUM(sales_amount) AS total_sales,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS latest_order_date

    FROM {{ ref('fact__sales') }}

    GROUP BY customer_hk

),

payments AS (

    SELECT
        customer_hk,
        COUNT(*) AS total_payments,
        SUM(payment_amount) AS total_payment_amount,

        SUM(
            CASE
                WHEN UPPER(TRIM(payment_status)) IN (
                    'SUCCESS',
                    'SUCCESSFUL',
                    'COMPLETED',
                    'PAID'
                )
                THEN payment_amount
                ELSE 0
            END
        ) AS total_collected_amount,

        MAX(payment_date) AS latest_payment_date

    FROM {{ ref('fact__payment') }}

    GROUP BY customer_hk

)

SELECT
    c.customer_hk,
    c.customer_nk,
    c.customer_id,
    c.customer_name,
    c.customer_type,
    c.customer_status,
    c.city,
    c.state,
    c.country,

    COALESCE(s.total_orders, 0) AS total_orders,
    COALESCE(s.total_quantity, 0) AS total_quantity,
    COALESCE(s.total_sales, 0) AS total_sales,

    COALESCE(p.total_payments, 0) AS total_payments,
    COALESCE(p.total_payment_amount, 0) AS total_payment_amount,
    COALESCE(p.total_collected_amount, 0) AS total_collected_amount,

    s.first_order_date,
    s.latest_order_date,
    p.latest_payment_date,

    CAST(SYSUTCDATETIME() AS DATETIME2(3)) AS meta__loaded_at

FROM {{ ref('dim__customer') }} AS c

LEFT JOIN sales AS s
    ON c.customer_hk = s.customer_hk

LEFT JOIN payments AS p
    ON c.customer_hk = p.customer_hk