-- Falla si una medición tiene fecha posterior al momento actual.
SELECT
    location_id,
    observed_at
FROM {{ ref('stg_weather') }}
WHERE CAST(observed_at AS BIGINT) > epoch(now())