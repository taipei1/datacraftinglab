\set ON_ERROR_STOP on
\encoding UTF8

-- ============================================================
-- BRONZE vrstva – MovieLens (Seminár 9, Zadanie 1a)
-- Zdrojové CSV sa načítavajú bez úpravy ako TEXT. Technické stĺpce
-- _source_file a _loaded_at identifikujú pôvod a čas importu.
-- Spustenie: psql -h localhost -U postgres -d movielens_elt -f 1_ingestion.sql
-- ============================================================

-- Pred spustením skriptu vytvorť databázu samostatne:
-- CREATE DATABASE movielens_elt;

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.ratings (
    id            TEXT,
    user_id       TEXT,
    movie_id      TEXT,
    rating        TEXT,
    rated_at      TEXT,
    _source_file  TEXT DEFAULT 'ratings.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.users (
    id            TEXT,
    age           TEXT,
    gender        TEXT,
    occupation_id TEXT,
    zip_code      TEXT,
    _source_file  TEXT DEFAULT 'users.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.movies (
    id            TEXT,
    title         TEXT,
    release_year  TEXT,
    _source_file  TEXT DEFAULT 'movies.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.occupations (
    id            TEXT,
    name          TEXT,
    _source_file  TEXT DEFAULT 'occupations.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.age_group (
    id            TEXT,
    name          TEXT,
    _source_file  TEXT DEFAULT 'age_group.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.genres (
    id            TEXT,
    name          TEXT,
    _source_file  TEXT DEFAULT 'genres.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.genres_movies (
    id            TEXT,
    movie_id      TEXT,
    genre_id      TEXT,
    _source_file  TEXT DEFAULT 'genres_movies.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);

BEGIN;

-- Úplný refresh: opakované spustenie nevytvorí duplicity.
TRUNCATE bronze.ratings, bronze.users, bronze.movies, bronze.occupations,
         bronze.age_group, bronze.genres, bronze.genres_movies;

\COPY bronze.ratings       (id, user_id, movie_id, rating, rated_at) FROM 'week-09/data/movielens/ratings.csv'       WITH (FORMAT csv, HEADER true)
\COPY bronze.users         (id, age, gender, occupation_id, zip_code) FROM 'week-09/data/movielens/users.csv'         WITH (FORMAT csv, HEADER true)
\COPY bronze.movies        (id, title, release_year) FROM 'week-09/data/movielens/movies.csv'                          WITH (FORMAT csv, HEADER true)
\COPY bronze.occupations   (id, name) FROM 'week-09/data/movielens/occupations.csv'                                    WITH (FORMAT csv, HEADER true)
\COPY bronze.age_group     (id, name) FROM 'week-09/data/movielens/age_group.csv'                                      WITH (FORMAT csv, HEADER true)
\COPY bronze.genres        (id, name) FROM 'week-09/data/movielens/genres.csv'                                         WITH (FORMAT csv, HEADER true)
\COPY bronze.genres_movies (id, movie_id, genre_id) FROM 'week-09/data/movielens/genres_movies.csv'                    WITH (FORMAT csv, HEADER true)

COMMIT;

-- Kontrola importu
SELECT 'ratings' AS table_name, count(*) AS rows FROM bronze.ratings
UNION ALL SELECT 'users', count(*) FROM bronze.users
UNION ALL SELECT 'movies', count(*) FROM bronze.movies
UNION ALL SELECT 'genres_movies', count(*) FROM bronze.genres_movies;
