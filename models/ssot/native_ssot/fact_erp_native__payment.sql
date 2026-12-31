{{
    config(
        materialized='table'
    )
}}

SELECT
    h.payment_hk,
    h.payment_nk,
    s.payment_sat_sk,

    op.order_hk,
    co.customer_hk,

    s.payment_id,
    o.order_id,
    s.payment_date,
    s.amount AS payment_amount,
    s.payment_method,
    s.status AS payment_status,

    s.updated_at,
    s.source_system,
    s.meta__record_source,
    s.meta__loaded_at

FROM {{ ref('prep_sat__erp_payment') }} AS s

INNER JOIN {{ ref('prep_hub__payment') }} AS h
    ON s.payment_hk = h.payment_hk

LEFT JOIN {{ ref('prep_link__order_payment') }} AS op
    ON h.payment_hk = op.payment_hk

LEFT JOIN {{ ref('prep_sat__erp_order') }} AS o
    ON op.order_hk = o.order_hk

LEFT JOIN {{ ref('prep_link__customer_order') }} AS co
    ON op.order_hk = co.order_hk