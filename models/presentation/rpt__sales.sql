{{
    config(
        materialized='table'
    )
}}

SELECT
    f.order_item_hk,
    f.order_hk,
    f.customer_hk,
    f.product_hk,

    f.order_id,
    f.order_item_id,
    f.order_date,
    f.order_status,

    c.customer_id,
    c.customer_name,
    c.customer_type,
    c.customer_status,
    c.city,
    c.state,
    c.country,

    p.product_id,
    p.product_name,
    p.category,

    f.quantity,
    f.unit_price,
    f.sales_amount,

    f.source_system,
    f.meta__record_source,
    f.meta__loaded_at

FROM {{ ref('fact__sales') }} AS f

LEFT JOIN {{ ref('dim__customer') }} AS c
    ON f.customer_hk = c.customer_hk

LEFT JOIN {{ ref('dim__product') }} AS p
    ON f.product_hk = p.product_hk