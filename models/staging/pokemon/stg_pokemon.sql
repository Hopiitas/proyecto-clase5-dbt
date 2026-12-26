
WITH source AS (

    SELECT *
    FROM {{ source('airbyte', 'pokemon') }}

),

renamed AS (

    SELECT
        CAST(id AS INTEGER) AS pokemon_id,
        LOWER(TRIM(name)) AS pokemon_name,
        CAST(height AS INTEGER) AS height,
        CAST(weight AS INTEGER) AS weight,
        CAST(base_experience AS INTEGER) AS base_experience,
        CAST(is_default AS BOOLEAN) AS is_default,
        _airbyte_extracted_at AS extracted_at

    FROM source

)

SELECT *
FROM renamed
