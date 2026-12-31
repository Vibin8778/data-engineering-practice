{{
    config(
        materialized='table'
    )
}}

SELECT
    h.order_item_hk,
    h.order_item_nk,
    s.order_item_sat_sk,

    co.customer_hk,
    oi.order_hk,
    ip.product_hk,

    s.order_item_id,
    o.order_id,
    o.order_date,
    o.order_status,

    s.quantity,
    s.unit_price,

    CAST(
        s.quantity * s.unit_price AS DECIMAL(18, 2)
    ) AS sales_amount,

    s.updated_at,
    s.source_system,
    s.meta__record_source,
    s.meta__loaded_at

FROM {{ ref('prep_sat__erp_order_item') }} AS s

INNER JOIN {{ ref('prep_hub__order_item') }} AS h
    ON s.order_item_hk = h.order_item_hk

LEFT JOIN {{ ref('prep_link__order_order_item') }} AS oi
    ON h.order_item_hk = oi.order_item_hk

LEFT JOIN {{ ref('prep_link__order_item_product') }} AS ip
    ON h.order_item_hk = ip.order_item_hk

LEFT JOIN {{ ref('prep_sat__erp_order') }} AS o
    ON oi.order_hk = o.order_hk

LEFT JOIN {{ ref('prep_link__customer_order') }} AS co
    ON oi.order_hk = co.order_hk