{{
    config(
        materialized='table'
    )
}}

SELECT
    h.supplier_hk,
    h.supplier_nk,
    s.supplier_sat_sk,
    s.supplier_id,
    s.supplier_name,
    s.email,
    s.phone,
    s.city,
    s.updated_at,
    s.source_system,
    s.meta__record_source,
    s.meta__loaded_at

FROM {{ ref('prep_sat__erp_supplier') }} AS s

INNER JOIN {{ ref('prep_hub__supplier') }} AS h
    ON s.supplier_hk = h.supplier_hk