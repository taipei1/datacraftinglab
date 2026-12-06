SELECT
    TRIM(education_id)::INT     AS education_id,
    TRIM(education_name)        AS education_name
FROM {{ source('bronze', 'education_levels') }}
