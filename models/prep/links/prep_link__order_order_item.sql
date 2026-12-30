-- depends_on: {{ ref('prep_hub__order') }}
-- depends_on: {{ ref('prep_hub__order_item') }}

{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_link(
    source_models=['stg_erp__order_items'],
    link_hk_column='order_order_item_hk',
    hub_hk_columns=['order_hk', 'order_item_hk']
) }}