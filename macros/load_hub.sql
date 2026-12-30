{% macro load_hub(source_models, hk_column, nk_column) %}

WITH source_data AS (

    {% for model in source_models %}

        SELECT
            {{ hk_column }},
            {{ nk_column }},
            meta__loaded_at,
            meta__record_source

        FROM {{ ref(model) }}

        {% if not loop.last %}

            UNION ALL

        {% endif %}

    {% endfor %}

),

deduplicated AS (

    SELECT
        {{ hk_column }},
        {{ nk_column }},
        meta__loaded_at,
        meta__record_source,

        ROW_NUMBER() OVER (
            PARTITION BY {{ hk_column }}
            ORDER BY
                meta__loaded_at ASC,
                meta__record_source ASC,
                {{ nk_column }} ASC
        ) AS row_num

    FROM source_data

)

SELECT
    s.{{ hk_column }},
    s.{{ nk_column }},
    s.meta__loaded_at,
    s.meta__record_source

FROM deduplicated AS s

WHERE s.row_num = 1

{% if is_incremental() %}

    AND NOT EXISTS (

        SELECT 1

        FROM {{ this }} AS h

        WHERE h.{{ hk_column }} = s.{{ hk_column }}

    )

{% endif %}

{% endmacro %}