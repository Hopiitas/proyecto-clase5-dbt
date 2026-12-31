
WITH pokemon AS (

    SELECT *
    FROM {{ ref('stg_pokemon') }}

),

transformed AS (

    SELECT
        pokemon_id,
        pokemon_name,
        height,
        weight,
        base_experience,
        is_default,
        extracted_at,

        height * 10 AS height_cm,

        weight / 10.0 AS weight_kg,

        CASE
            WHEN height * 10 <= 50 THEN 'Pequeno'
            WHEN height * 10 <= 150 THEN 'Mediano'
            ELSE 'Grande'
        END AS size_category,

        CASE
            WHEN base_experience IS NULL THEN NULL
            WHEN base_experience <= 50 THEN 'Baja'
            WHEN base_experience <= 100 THEN 'Media'
            ELSE 'Alta'
        END AS experience_category

    FROM pokemon

)

SELECT *
FROM transformed
