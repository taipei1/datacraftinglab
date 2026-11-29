
  create view "movielens_dbt"."dbt_reporting"."rpt_movie_ratings__dbt_tmp"
    
    
  as (
    SELECT
    m.title,
    COUNT(*)                AS rating_count,
    ROUND(AVG(r.rating), 2) AS avg_rating
FROM "movielens_dbt"."dbt_marts"."fact_rating" r
JOIN "movielens_dbt"."dbt_marts"."dim_movie" m ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(*) >= 100
ORDER BY avg_rating DESC, rating_count DESC
LIMIT 10
  );