\set ON_ERROR_STOP on
\encoding UTF8

-- ============================================================
-- BRONZE vrstva – AmazonBooks (Seminár 11, Zadanie 1b)
-- Zdroj: 5 CSV súborov z datasetu AmazonBooks.
-- Všetky stĺpce sú TEXT, pridané sú technické metadáta.
-- Spustenie: psql -h localhost -U postgres -d amazonbooks_project \
--              -f ingestion/1ab_ingestion.sql
-- ============================================================

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.books (
    isbn         TEXT,
    title        TEXT,
    author       TEXT,
    release_year TEXT,
    publisher    TEXT,
    _source_file TEXT DEFAULT 'books.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.users (
    user_id       TEXT,
    first_name    TEXT,
    last_name     TEXT,
    age           TEXT,
    gender        TEXT,
    occupation_id TEXT,
    education_id  TEXT,
    _source_file  TEXT DEFAULT 'users.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.ratings (
    isbn         TEXT,
    user_id      TEXT,
    rating       TEXT,
    rating_ts    TEXT,
    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.occupations (
    occupation_id   TEXT,
    occupation_name TEXT,
    _source_file    TEXT DEFAULT 'occupations.csv',
    _loaded_at      TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.education_levels (
    education_id   TEXT,
    education_name TEXT,
    _source_file   TEXT DEFAULT 'education_levels.csv',
    _loaded_at     TIMESTAMPTZ DEFAULT now()
);

TRUNCATE bronze.books, bronze.users, bronze.ratings,
         bronze.occupations, bronze.education_levels;

\COPY bronze.books (isbn, title, author, release_year, publisher) FROM 'ingestion/data/books.csv' WITH (FORMAT csv, DELIMITER ',', HEADER true)
\COPY bronze.users (user_id, first_name, last_name, age, gender, occupation_id, education_id) FROM 'ingestion/data/users.csv' WITH (FORMAT csv, DELIMITER ',', HEADER true)
\COPY bronze.ratings (isbn, user_id, rating, rating_ts) FROM 'ingestion/data/ratings.csv' WITH (FORMAT csv, DELIMITER ',', HEADER true)
\COPY bronze.occupations (occupation_id, occupation_name) FROM 'ingestion/data/occupations.csv' WITH (FORMAT csv, DELIMITER ',', HEADER true)
\COPY bronze.education_levels (education_id, education_name) FROM 'ingestion/data/education_levels.csv' WITH (FORMAT csv, DELIMITER ',', HEADER true)

SELECT 'books' AS table_name, count(*) FROM bronze.books
UNION ALL SELECT 'users', count(*) FROM bronze.users
UNION ALL SELECT 'ratings', count(*) FROM bronze.ratings
UNION ALL SELECT 'occupations', count(*) FROM bronze.occupations
UNION ALL SELECT 'education_levels', count(*) FROM bronze.education_levels;
