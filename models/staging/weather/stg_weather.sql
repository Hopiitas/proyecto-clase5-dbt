
WITH source AS (

    SELECT *
    FROM {{ source('airbyte', 'current_weather') }}

),

renamed AS (

    SELECT
        CAST(dt AS BIGINT) AS observed_at,
        CAST(id AS BIGINT) AS location_id,
        TRIM(name) AS location_name,
        CAST(timezone AS INTEGER) AS timezone,
        CAST(visibility AS INTEGER) AS visibility,

        TRY_CAST(json_extract_string(main, '$.temp') AS DOUBLE)
            AS temperature,

        TRY_CAST(json_extract_string(main, '$.feels_like') AS DOUBLE)
            AS feels_like,

        TRY_CAST(json_extract_string(main, '$.humidity') AS INTEGER)
            AS humidity,

        json_extract_string(weather, '$[0].description')
            AS weather_description,

        TRY_CAST(json_extract_string(coord, '$.lat') AS DOUBLE)
            AS latitude,

        TRY_CAST(json_extract_string(coord, '$.lon') AS DOUBLE)
            AS longitude

    FROM source

)

SELECT *
FROM renamed
