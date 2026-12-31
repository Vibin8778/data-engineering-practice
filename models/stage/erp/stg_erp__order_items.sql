WITH source_data AS (

    SELECT
        *,
        CONCAT('ERP|', CAST(order_item_id AS VARCHAR(20)))
            AS order_item_nk,

        CONCAT('ERP|', CAST(order_id AS VARCHAR(20)))
            AS order_nk,

        CONCAT('ERP|', CAST(product_id AS VARCHAR(20)))
            AS product_nk

    FROM {{ source('erp', 'order_items') }}

),

link_keys AS (

    SELECT
        *,
        CONCAT(
            'ORDER_ORDER_ITEM|', order_nk, '|', order_item_nk
        ) AS order_order_item_nk,

        CONCAT(
            'ORDER_ITEM_PRODUCT|', order_item_nk, '|', product_nk
        ) AS order_item_product_nk

    FROM source_data

)

SELECT
    CAST(HASHBYTES('MD5', order_item_nk) AS BINARY(16))
        AS order_item_hk,

    CAST(HASHBYTES('MD5', order_nk) AS BINARY(16))
        AS order_hk,

    CAST(HASHBYTES('MD5', product_nk) AS BINARY(16))
        AS product_hk,

    CAST(HASHBYTES('MD5', order_order_item_nk) AS BINARY(16))
        AS order_order_item_hk,

    CAST(HASHBYTES('MD5', order_item_product_nk) AS BINARY(16))
        AS order_item_product_hk,

    order_item_nk,
    order_nk,
    product_nk,
    order_order_item_nk,
    order_item_product_nk,

    order_item_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    updated_at,

    CAST('ERP' AS VARCHAR(50)) AS source_system,

    CAST('ERP.ORDER_ITEMS' AS NVARCHAR(128))
        AS meta__record_source,

    CAST(SYSUTCDATETIME() AS DATETIME2(3))
        AS meta__loaded_at

FROM link_keys