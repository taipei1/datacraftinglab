
  create view "movielens_dbt"."dbt_staging"."stg_users__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(id)::INT            AS user_id,
    TRIM(age)::INT           AS age,
    UPPER(TRIM(gender))      AS gender,
    TRIM(occupation_id)::INT AS occupation_id,
    TRIM(zip_code)           AS zip_code
FROM "movielens_dbt"."bronze"."users"
  );