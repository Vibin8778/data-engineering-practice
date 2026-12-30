WITH source_data AS (

    SELECT
        *,
        CONCAT(
            'CRM|',
            CAST(customer_id AS VARCHAR(20))
        ) AS customer_nk

    FROM {{ source('crm', 'customers') }}

),

final AS (

    SELECT
        CAST(
            HASHBYTES('MD5', customer_nk)
            AS BINARY(16)
        ) AS customer_hk,

        customer_nk,
        customer_id,
        customer_name,
        email,
        city,
        created_at,
        updated_at,
        phone_number,
        state,
        country,
        postal_code,
        customer_type,
        registration_date,
        customer_status,
        loyalty_points,
        credit_limit,
        preferred_payment,
        customer_rating,

        CAST('CRM' AS VARCHAR(50)) AS source_system,

        CAST(
            'CRM.CUSTOMERS' AS NVARCHAR(128)
        ) AS meta__record_source,

        CAST(
            SYSUTCDATETIME() AS DATETIME2(3)
        ) AS meta__loaded_at

    FROM source_data

)

SELECT *
FROM final