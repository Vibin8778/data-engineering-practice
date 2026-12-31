{{
    config(
        materialized='table'
    )
}}

WITH latest_records AS (

    {{ get_latest_records(
        relation=ref('stg_erp__products'),
        partition_columns=['product_hk'],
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
            CONCAT('SAT_ERP_PRODUCT|', product_nk)
        ) AS BINARY(16)
    ) AS product_sat_sk,

    product_hk,
    product_nk,
    product_id,
    product_name,
    category,
    unit_price,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM latest_records