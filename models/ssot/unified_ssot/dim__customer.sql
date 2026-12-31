{{
    config(
        materialized='table'
    )
}}

SELECT
    customer_hk,
    customer_nk,
    customer_sat_sk,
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

FROM {{ ref('dim_crm_native__customer') }}