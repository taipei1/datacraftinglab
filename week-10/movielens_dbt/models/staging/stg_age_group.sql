-- Alternatívny názov modelu podľa zadania Seminár 10, Zadanie 1c (Úloha 1).
-- Logicky identický so stg_age_groups.sql, ktorý používa dim_user cez ref().
SELECT
    TRIM(id)::INT   AS age_group_id,
    TRIM(name)      AS age_group_name
FROM {{ source('bronze', 'age_group') }}
