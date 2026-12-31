{{
    config(
        materialized='table'
    )
}}

SELECT
    product_hk,
    product_nk,
    product_sat_sk,
    product_id,
    product_name,
    category,
    unit_price,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM {{ ref('dim_erp_native__product') }}