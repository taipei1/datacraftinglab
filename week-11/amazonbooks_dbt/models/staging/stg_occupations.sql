SELECT
    TRIM(occupation_id)::INT    AS occupation_id,
    TRIM(occupation_name)       AS occupation_name
FROM {{ source('bronze', 'occupations') }}
