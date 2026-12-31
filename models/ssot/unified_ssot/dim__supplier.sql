{{
    config(
        materialized='table'
    )
}}

SELECT
    supplier_hk,
    supplier_nk,
    supplier_sat_sk,
    supplier_id,
    supplier_name,
    email,
    phone,
    city,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM {{ ref('dim_erp_native__supplier') }}