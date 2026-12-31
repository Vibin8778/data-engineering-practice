{{ config(materialized='table') }}

WITH latest_records AS (

    {{ get_latest_records(
        relation=ref('stg_erp__payments'),
        partition_columns=['payment_hk'],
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
            CONCAT('SAT_ERP_PAYMENT|', payment_nk)
        ) AS BINARY(16)
    ) AS payment_sat_sk,

    payment_hk,
    payment_nk,
    payment_id,
    payment_date,
    amount,
    payment_method,
    status,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM latest_records