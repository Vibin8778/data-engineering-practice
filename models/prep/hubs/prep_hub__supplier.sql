{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_hub(
    source_models=['stg_erp__suppliers'],
    hk_column='supplier_hk',
    nk_column='supplier_nk'
) }}