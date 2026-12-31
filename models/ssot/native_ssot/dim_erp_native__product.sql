{{
    config(
        materialized='table'
    )
}}

SELECT
    h.product_hk,
    h.product_nk,
    s.product_sat_sk,
    s.product_id,
    s.product_name,
    s.category,
    s.unit_price,
    s.updated_at,
    s.source_system,
    s.meta__record_source,
    s.meta__loaded_at

FROM {{ ref('prep_sat__erp_product') }} AS s

INNER JOIN {{ ref('prep_hub__product') }} AS h
    ON s.product_hk = h.product_hk