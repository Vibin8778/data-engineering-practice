{{
    config(
        materialized='table'
    )
}}

SELECT
    h.customer_hk,
    h.customer_nk,
    s.customer_sat_sk,
    s.customer_id,
    s.customer_name,
    s.email,
    s.city,
    s.phone_number,
    s.state,
    s.country,
    s.postal_code,
    s.customer_type,
    s.registration_date,
    s.customer_status,
    s.loyalty_points,
    s.credit_limit,
    s.preferred_payment,
    s.customer_rating,
    s.created_at,
    s.updated_at,
    s.source_system,
    s.meta__record_source,
    s.meta__loaded_at

FROM {{ ref('prep_sat__crm_customer') }} AS s

INNER JOIN {{ ref('prep_hub__customer') }} AS h
    ON s.customer_hk = h.customer_hk