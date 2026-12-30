WITH source_data AS (

    SELECT
        *,

        CONCAT(
            'ERP|',
            CAST(payment_id AS VARCHAR(20))
        ) AS payment_nk,

        CONCAT(
            'ERP|',
            CAST(order_id AS VARCHAR(20))
        ) AS order_nk

    FROM {{ source('erp', 'payments') }}

)

SELECT
    CAST(HASHBYTES('MD5', payment_nk) AS BINARY(16))
        AS payment_hk,

    CAST(HASHBYTES('MD5', order_nk) AS BINARY(16))
        AS order_hk,

    payment_nk,
    order_nk,

    payment_id,
    order_id,
    payment_date,
    amount,
    payment_method,
    status,
    updated_at,

    CAST('ERP' AS VARCHAR(50))
        AS source_system,

    CAST('ERP.PAYMENTS' AS NVARCHAR(128))
        AS meta__record_source,

    CAST(SYSUTCDATETIME() AS DATETIME2(3))
        AS meta__loaded_at

FROM source_data