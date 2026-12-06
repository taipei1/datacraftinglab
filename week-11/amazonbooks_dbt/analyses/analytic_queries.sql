-- Analytické dotazy pre 5 vizualizácií projektu AmazonBooks.
-- Spúšťajú sa nad reporting vrstvou dbt (schéma dbt_reporting).

-- 1) Top 10 kníh podľa priemerného hodnotenia (min. 2 hodnotenia)
SELECT title, author, rating_count, avg_rating
FROM {{ ref('rpt_top_books') }}
ORDER BY avg_rating DESC, rating_count DESC;

-- 2) Hodnotenia podľa vekovej skupiny
SELECT age_group, rating_count, users_count, avg_rating
FROM {{ ref('rpt_ratings_by_age_group') }}
ORDER BY age_group;

-- 3) Počet hodnotení podľa mesiaca
SELECT rating_month::DATE, rating_count, users_count, avg_rating
FROM {{ ref('rpt_ratings_by_month') }}
ORDER BY rating_month;

-- 4) Top 10 vydavateľstiev podľa počtu hodnotení
SELECT publisher, rating_count, books_count, avg_rating
FROM {{ ref('rpt_top_publishers') }}
ORDER BY rating_count DESC;

-- 5) Rozloženie hodnotenia 1–5
SELECT rating, rating_count, share_pct
FROM {{ ref('rpt_rating_distribution') }}
ORDER BY rating;
