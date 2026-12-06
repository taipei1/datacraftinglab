-- Používateľská dimenzia (SCD Type 2): aktuálna verzia bez dbt_valid_to.
-- Meno povolania a vzdelania je denormalizované zo zdrojovej snehovej štruktúry.
SELECT
    u.user_id,
    u.full_name,
    u.age,
    CASE
        WHEN u.age < 25 THEN '18-24'
        WHEN u.age < 35 THEN '25-34'
        WHEN u.age < 45 THEN '35-44'
        WHEN u.age < 55 THEN '45-54'
        WHEN u.age < 65 THEN '55-64'
        ELSE '65+'
    END                         AS age_group,
    u.gender,
    o.occupation_name,
    e.education_name,
    u.dbt_valid_from            AS valid_from,
    u.dbt_valid_to              AS valid_to
FROM {{ ref('user_snapshot') }} u
LEFT JOIN {{ ref('stg_occupations') }} o
       ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e
       ON e.education_id = u.education_id
WHERE u.dbt_valid_to IS NULL
