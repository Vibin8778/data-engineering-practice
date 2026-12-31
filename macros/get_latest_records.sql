{% macro get_latest_records(
    relation,
    partition_columns,
    order_columns
) %}

SELECT
    *

FROM (

    SELECT
        *,

        ROW_NUMBER() OVER (

            PARTITION BY
                {{ partition_columns | join(', ') }}

            ORDER BY
                {{ order_columns | join(', ') }}

        ) AS row_num

    FROM {{ relation }}

) AS ranked_records

WHERE row_num = 1

{% endmacro %}