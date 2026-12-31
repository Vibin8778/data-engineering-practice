{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_hub(
    source_models=['stg_erp__payments'],
    hk_column='payment_hk',
    nk_column='payment_nk'
) }}