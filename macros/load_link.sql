{% macro load_link(source_models, link_hk_column, hub_hk_columns) %}

WITH source_data AS (

    {% for model in source_models %}

        SELECT
            {{ link_hk_column }},

            {% for hk in hub_hk_columns %}
                {{ hk }},
            {% endfor %}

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
        *,

        ROW_NUMBER() OVER (
            PARTITION BY {{ link_hk_column }}
            ORDER BY
                meta__loaded_at ASC,
                meta__record_source ASC
        ) AS row_num

    FROM source_data

)

SELECT
    s.{{ link_hk_column }},

    {% for hk in hub_hk_columns %}
        s.{{ hk }},
    {% endfor %}

    s.meta__loaded_at,
    s.meta__record_source

FROM deduplicated AS s

WHERE s.row_num = 1

{% if is_incremental() %}

    AND NOT EXISTS (

        SELECT 1

        FROM {{ this }} AS l

        WHERE l.{{ link_hk_column }} = s.{{ link_hk_column }}

    )

{% endif %}

{% endmacro %}