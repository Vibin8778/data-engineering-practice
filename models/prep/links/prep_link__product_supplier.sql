-- depends_on: {{ ref('prep_hub__product') }}
-- depends_on: {{ ref('prep_hub__supplier') }}

{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        full_refresh=false
    )
}}

{{ load_link(
    source_models=['stg_erp__products'],
    link_hk_column='product_supplier_hk',
    hub_hk_columns=['product_hk', 'supplier_hk']
) }}