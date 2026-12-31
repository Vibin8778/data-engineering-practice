{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_hub(
    source_models=['stg_erp__orders'],
    hk_column='order_hk',
    nk_column='order_nk'
) }}