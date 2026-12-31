{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_hub(
    source_models=['stg_crm__customers'],
    hk_column='customer_hk',
    nk_column='customer_nk'
) }}