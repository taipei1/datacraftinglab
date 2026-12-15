-- Analytické dotazy pre 5 vizualizácií semestrálneho projektu.
-- Spúšťajú sa nad reporting vrstvou dbt (schéma dbt_reporting).

-- 1) Vývoj tržieb podľa mesiaca objednávky
SELECT order_month::DATE, order_count, items_sold, revenue
FROM {{ ref('rpt_revenue_by_month') }}
ORDER BY order_month;

-- 2) Top 10 produktov podľa tržby
SELECT product_name, category_name, units_sold, revenue
FROM {{ ref('rpt_top_products') }}
ORDER BY revenue DESC;

-- 3) Tržby podľa krajiny zákazníka (top 10)
SELECT country, order_count, revenue
FROM {{ ref('rpt_revenue_by_country') }}
ORDER BY revenue DESC
LIMIT 10;

-- 4) Top 10 zákazníkov podľa tržby
SELECT customer_name, country, order_count, items_sold, revenue
FROM {{ ref('rpt_top_customers') }}
ORDER BY revenue DESC;

-- 5) Tržby podľa kategórie produktov
SELECT category_name, order_count, items_sold, revenue
FROM {{ ref('rpt_revenue_by_category') }}
ORDER BY revenue DESC;

-- 6) Tržby podľa zamestnanca (doplnkový prehľad)
SELECT full_name, order_count, revenue
FROM {{ ref('rpt_employee_sales') }}
ORDER BY revenue DESC;
