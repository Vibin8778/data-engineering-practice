WITH source_data AS (

    SELECT
        *,
        CONCAT(
            'ERP|',
            CAST(supplier_id AS VARCHAR(20))
        ) AS supplier_nk

    FROM {{ source('erp', 'suppliers') }}

)

SELECT
    CAST(HASHBYTES('MD5', supplier_nk) AS BINARY(16))
        AS supplier_hk,

    supplier_nk,
    supplier_id,
    supplier_name,
    email,
    phone,
    city,
    updated_at,

    CAST('ERP' AS VARCHAR(50)) AS source_system,

    CAST('ERP.SUPPLIERS' AS NVARCHAR(128))
        AS meta__record_source,

    CAST(SYSUTCDATETIME() AS DATETIME2(3))
        AS meta__loaded_at

FROM source_data