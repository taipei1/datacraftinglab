SELECT
    TRIM(user_id)::INT         AS user_id,
    TRIM(first_name)           AS first_name,
    TRIM(last_name)            AS last_name,
    TRIM(first_name) || ' ' || TRIM(last_name) AS full_name,
    TRIM(age)::INT             AS age,
    TRIM(gender)               AS gender,
    TRIM(occupation_id)::INT   AS occupation_id,
    TRIM(education_id)::INT    AS education_id
FROM {{ source('bronze', 'users') }}
