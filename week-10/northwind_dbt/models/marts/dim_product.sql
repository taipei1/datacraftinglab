SELECT
    p.product_id,
    p.product_name,
    COALESCE(c.category_name, 'unknown') AS category_name,
    COALESCE(s.supplier_name, 'unknown') AS supplier_name,
    p.unit,
    p.unit_price
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('stg_categories') }} c ON c.category_id = p.category_id
LEFT JOIN {{ ref('stg_suppliers') }}  s ON s.supplier_id = p.supplier_id
