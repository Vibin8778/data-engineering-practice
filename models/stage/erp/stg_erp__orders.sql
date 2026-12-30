WITH source_data AS (

    SELECT
        *,
        CONCAT('ERP|', CAST(order_id AS VARCHAR(20)))
            AS order_nk,

        CONCAT('CRM|', CAST(customer_id AS VARCHAR(20)))
            AS customer_nk

    FROM {{ source('erp', 'orders') }}

),

link_keys AS (

    SELECT
        *,
        CONCAT(
            'CUSTOMER_ORDER|',
            customer_nk,
            '|',
            order_nk
        ) AS customer_order_nk

    FROM source_data

)

SELECT
    CAST(HASHBYTES('MD5', order_nk) AS BINARY(16))
        AS order_hk,

    CAST(HASHBYTES('MD5', customer_nk) AS BINARY(16))
        AS customer_hk,

    CAST(HASHBYTES('MD5', customer_order_nk) AS BINARY(16))
        AS customer_order_hk,

    order_nk,
    customer_nk,
    customer_order_nk,

    order_id,
    customer_id,
    order_date,
    order_status,
    updated_at,

    CAST('ERP' AS VARCHAR(50)) AS source_system,

    CAST('ERP.ORDERS' AS NVARCHAR(128))
        AS meta__record_source,

    CAST(SYSUTCDATETIME() AS DATETIME2(3))
        AS meta__loaded_at

FROM link_keys