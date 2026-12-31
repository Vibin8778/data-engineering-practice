{{
    config(
        materialized='table'
    )
}}

SELECT
    payment_hk,
    payment_nk,
    payment_sat_sk,
    order_hk,
    customer_hk,
    payment_id,
    order_id,
    payment_date,
    payment_amount,
    payment_method,
    payment_status,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM {{ ref('fact_erp_native__payment') }}