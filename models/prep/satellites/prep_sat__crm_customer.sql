-- depends_on: {{ ref('prep_hub__customer') }}

{{
    config(
        materialized='table'
    )
}}

WITH latest_records AS (

    {{ get_latest_records(
        relation=ref('stg_crm__customers'),
        partition_columns=['customer_hk'],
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
            CONCAT('SAT_CRM_CUSTOMER|', customer_nk)
        ) AS BINARY(16)
    ) AS customer_sat_sk,

    customer_hk,
    customer_nk,
    customer_id,
    customer_name,
    email,
    city,
    phone_number,
    state,
    country,
    postal_code,
    customer_type,
    registration_date,
    customer_status,
    loyalty_points,
    credit_limit,
    preferred_payment,
    customer_rating,
    created_at,
    updated_at,
    source_system,
    meta__record_source,
    meta__loaded_at

FROM latest_records