-- depends_on: {{ ref('prep_hub__order_item') }}
-- depends_on: {{ ref('prep_hub__product') }}

{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_link(
    source_models=['stg_erp__order_items'],
    link_hk_column='order_item_product_hk',
    hub_hk_columns=['order_item_hk', 'product_hk']
) }}