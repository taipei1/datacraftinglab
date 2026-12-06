-- Celá história používateľských atribútov (SCD Type 2).
SELECT
    u.user_id,
    u.full_name,
    u.age,
    u.gender,
    o.occupation_name,
    e.education_name,
    u.dbt_valid_from            AS valid_from,
    u.dbt_valid_to              AS valid_to,
    (u.dbt_valid_to IS NULL)    AS is_current
FROM {{ ref('user_snapshot') }} u
LEFT JOIN {{ ref('stg_occupations') }} o
       ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e
       ON e.education_id = u.education_id
