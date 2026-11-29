
  
    

  create  table "movielens_dbt"."dbt_marts"."dim_movie__dbt_tmp"
  
  
    as
  
  (
    SELECT
    m.movie_id,
    m.title,
    m.release_year,
    COALESCE(g.genre_list, 'unknown') AS genre_list
FROM "movielens_dbt"."dbt_staging"."stg_movies" m
LEFT JOIN (
    SELECT
        gm.movie_id,
        STRING_AGG(ge.genre_name, ', ' ORDER BY ge.genre_name) AS genre_list
    FROM "movielens_dbt"."dbt_staging"."stg_genres_movies" gm
    JOIN "movielens_dbt"."dbt_staging"."stg_genres" ge ON ge.genre_id = gm.genre_id
    GROUP BY gm.movie_id
) g ON g.movie_id = m.movie_id
  );
  