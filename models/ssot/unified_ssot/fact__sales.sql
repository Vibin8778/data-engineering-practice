{{
    config(
        materialized='table'
    )
}}

SELECT
    order_item_hk,
    order_item_nk,
    order_item_sat_sk,
    customer_hk,
    order_hk,
    product_hk,
    order_item_id,
    order_id,
    order_date,
    order_status,
    quantity,
    unit_price,
    sales_amount,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM {{ ref('fact_erp_native__sales') }}