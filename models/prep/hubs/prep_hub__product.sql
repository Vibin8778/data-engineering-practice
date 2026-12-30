{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_hub(
    source_models=['stg_erp__products'],
    hk_column='product_hk',
    nk_column='product_nk'
) }}