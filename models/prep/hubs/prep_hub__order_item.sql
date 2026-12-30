{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_hub(
    source_models=['stg_erp__order_items'],
    hk_column='order_item_hk',
    nk_column='order_item_nk'
) }}