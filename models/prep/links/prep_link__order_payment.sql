-- depends_on: {{ ref('prep_hub__order') }}
-- depends_on: {{ ref('prep_hub__payment') }}

{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_link(
    source_models=['stg_erp__payments'],
    link_hk_column='order_payment_hk',
    hub_hk_columns=['order_hk', 'payment_hk']
) }}