
{{
    config(
        materialized='table'
    )
}}

WITH latest_records AS (

    {{ get_latest_records(
        relation=ref('stg_erp__suppliers'),
        partition_columns=['supplier_hk'],
        order_columns=[
            'meta__loaded_at DESC',
            'updated_at DESC'
        ]
    ) }}

)

SELECT

    CAST(
        HASHBYTES(
            'MD5',
            CONCAT('SAT_ERP_SUPPLIER|', supplier_nk)
        ) AS BINARY(16)
    ) AS supplier_sat_sk,

    supplier_hk,
    supplier_nk,
    supplier_id,
    supplier_name,
    email,
    phone,
    city,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM latest_records