{{ config(materialized='table') }}

SELECT
    pokemon_id,
    pokemon_name,
    height_cm,
    weight_kg,
    base_experience,
    size_category,
    experience_category,
    is_default,
    extracted_at

FROM {{ ref('int_pokemon') }}