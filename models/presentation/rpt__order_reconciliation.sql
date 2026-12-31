{{
    config(
        materialized='table'
    )
}}

WITH sales AS (

    SELECT
        order_hk,
        order_id,
        customer_hk,
        order_date,
        order_status,

        COUNT(*) AS total_order_items,
        SUM(quantity) AS total_quantity,

        CAST(
            SUM(sales_amount) AS DECIMAL(28, 2)
        ) AS total_sales

    FROM {{ ref('fact__sales') }}

    GROUP BY
        order_hk,
        order_id,
        customer_hk,
        order_date,
        order_status

),

payments AS (

    SELECT
        order_hk,
        order_id,
        customer_hk,

        COUNT(*) AS total_payments,

        CAST(
            SUM(payment_amount) AS DECIMAL(28, 2)
        ) AS total_payment_amount,

        CAST(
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
            ) AS DECIMAL(28, 2)
        ) AS total_collected_amount

    FROM {{ ref('fact__payment') }}

    GROUP BY
        order_hk,
        order_id,
        customer_hk

),

reconciliation AS (

    SELECT
        COALESCE(s.order_hk, p.order_hk) AS order_hk,
        COALESCE(s.order_id, p.order_id) AS order_id,
        COALESCE(s.customer_hk, p.customer_hk) AS customer_hk,

        s.order_date,
        s.order_status,

        COALESCE(s.total_order_items, 0) AS total_order_items,
        COALESCE(s.total_quantity, 0) AS total_quantity,
        COALESCE(s.total_sales, 0) AS total_sales,

        COALESCE(p.total_payments, 0) AS total_payments,
        COALESCE(p.total_payment_amount, 0) AS total_payment_amount,
        COALESCE(p.total_collected_amount, 0) AS total_collected_amount,

        CASE
            WHEN s.order_hk IS NULL THEN 0
            ELSE 1
        END AS has_sales,

        CASE
            WHEN p.order_hk IS NULL THEN 0
            ELSE 1
        END AS has_payments

    FROM sales AS s

    FULL OUTER JOIN payments AS p
        ON s.order_hk = p.order_hk

)

SELECT
    r.order_hk,
    r.order_id,
    r.customer_hk,
    c.customer_name,

    r.order_date,
    r.order_status,
    r.total_order_items,
    r.total_quantity,
    r.total_sales,
    r.total_payments,
    r.total_payment_amount,
    r.total_collected_amount,

    r.total_sales - r.total_collected_amount
        AS variance_amount,

    CASE
        WHEN r.has_sales = 0 THEN 'NO SALES'
        WHEN r.has_payments = 0 THEN 'NO PAYMENT'
        WHEN r.total_sales = r.total_collected_amount THEN 'MATCHED'
        WHEN r.total_sales > r.total_collected_amount THEN 'UNDERPAID'
        WHEN r.total_sales < r.total_collected_amount THEN 'OVERPAID'
        ELSE 'UNKNOWN'
    END AS reconciliation_status,

    CAST(SYSUTCDATETIME() AS DATETIME2(3)) AS meta__loaded_at

FROM reconciliation AS r

LEFT JOIN {{ ref('dim__customer') }} AS c
    ON r.customer_hk = c.customer_hk