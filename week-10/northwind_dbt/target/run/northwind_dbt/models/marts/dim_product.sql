
  
    

  create  table "northwind_dbt"."dbt_marts"."dim_product__dbt_tmp"
  
  
    as
  
  (
    SELECT
    p.product_id,
    p.product_name,
    COALESCE(c.category_name, 'unknown') AS category_name,
    COALESCE(s.supplier_name, 'unknown') AS supplier_name,
    p.unit,
    p.unit_price
FROM "northwind_dbt"."dbt_staging"."stg_products" p
LEFT JOIN "northwind_dbt"."dbt_staging"."stg_categories" c ON c.category_id = p.category_id
LEFT JOIN "northwind_dbt"."dbt_staging"."stg_suppliers"  s ON s.supplier_id = p.supplier_id
  );
  