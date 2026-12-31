{{
    config(
        materialized='table'
    )
}}

SELECT
    f.payment_hk,
    f.order_hk,
    f.customer_hk,

    f.payment_id,
    f.order_id,
    f.payment_date,
    f.payment_amount,
    f.payment_method,
    f.payment_status,

    c.customer_id,
    c.customer_name,
    c.customer_type,
    c.city,
    c.state,
    c.country,

    f.source_system,
    f.meta__record_source,
    f.meta__loaded_at

FROM {{ ref('fact__payment') }} AS f

LEFT JOIN {{ ref('dim__customer') }} AS c
    ON f.customer_hk = c.customer_hk