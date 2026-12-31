-- Falla si un Pokémon sin experiencia base recibió una categoría.
SELECT
    pokemon_id,
    base_experience,
    experience_category
FROM {{ ref('int_pokemon') }}
WHERE base_experience IS NULL
  AND experience_category IS NOT NULL