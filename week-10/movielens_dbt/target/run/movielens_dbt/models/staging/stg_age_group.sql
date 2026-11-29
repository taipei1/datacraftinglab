
  create view "movielens_dbt"."dbt_staging"."stg_age_group__dbt_tmp"
    
    
  as (
    -- Alternatívny názov modelu podľa zadania Seminár 10, Zadanie 1c (Úloha 1).
-- Logicky identický so stg_age_groups.sql, ktorý používa dim_user cez ref().
SELECT
    TRIM(id)::INT   AS age_group_id,
    TRIM(name)      AS age_group_name
FROM "movielens_dbt"."bronze"."age_group"
  );