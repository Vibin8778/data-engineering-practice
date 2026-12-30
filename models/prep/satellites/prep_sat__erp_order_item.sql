-- depends_on: {{ ref('prep_hub__order_item') }}

{{
    config(
        materialized='table'
    )
}}

WITH latest_records AS (

    {{ get_latest_records(
        relation=ref('stg_erp__order_items'),
        partition_columns=['order_item_hk'],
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
            CONCAT('SAT_ERP_ORDER_ITEM|', order_item_nk)
        ) AS BINARY(16)
    ) AS order_item_sat_sk,

    order_item_hk,
    order_item_nk,
    order_item_id,
    quantity,
    unit_price,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM latest_records