-- depends_on: {{ ref('prep_hub__order') }}

{{
    config(
        materialized='table'
    )
}}

WITH latest_records AS (

    {{ get_latest_records(
        relation=ref('stg_erp__orders'),
        partition_columns=['order_hk'],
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
            CONCAT('SAT_ERP_ORDER|', order_nk)
        ) AS BINARY(16)
    ) AS order_sat_sk,

    order_hk,
    order_nk,
    order_id,
    order_date,
    order_status,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM latest_records