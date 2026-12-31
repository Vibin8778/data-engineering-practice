WITH source_data AS (

    SELECT
        *,
        CONCAT('ERP|', CAST(product_id AS VARCHAR(20)))
            AS product_nk,

        CONCAT('ERP|', CAST(supplier_id AS VARCHAR(20)))
            AS supplier_nk

    FROM {{ source('erp', 'products') }}

),

link_keys AS (

    SELECT
        *,
        CONCAT(
            'PRODUCT_SUPPLIER|', product_nk, '|', supplier_nk
        ) AS product_supplier_nk

    FROM source_data

)

SELECT
    CAST(HASHBYTES('MD5', product_nk) AS BINARY(16))
        AS product_hk,

    CAST(HASHBYTES('MD5', supplier_nk) AS BINARY(16))
        AS supplier_hk,

    CAST(HASHBYTES('MD5', product_supplier_nk) AS BINARY(16))
        AS product_supplier_hk,

    product_nk,
    supplier_nk,
    product_supplier_nk,

    product_id,
    product_name,
    category,
    unit_price,
    updated_at,
    supplier_id,

    CAST('ERP' AS VARCHAR(50)) AS source_system,

    CAST('ERP.PRODUCTS' AS NVARCHAR(128))
        AS meta__record_source,

    CAST(SYSUTCDATETIME() AS DATETIME2(3))
        AS meta__loaded_at

FROM link_keys