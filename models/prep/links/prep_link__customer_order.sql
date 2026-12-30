-- depends_on: {{ ref('prep_hub__customer') }}
-- depends_on: {{ ref('prep_hub__order') }}

{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_link(
    source_models=['stg_erp__orders'],
    link_hk_column='customer_order_hk',
    hub_hk_columns=['customer_hk', 'order_hk']
) }}