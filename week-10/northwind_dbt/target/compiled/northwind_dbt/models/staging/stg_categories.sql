SELECT
    TRIM(categoryid)::INT   AS category_id,
    TRIM(categoryname)      AS category_name,
    TRIM(description)       AS description
FROM "northwind_dbt"."bronze"."categories"