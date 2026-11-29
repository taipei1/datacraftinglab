\set ON_ERROR_STOP on
\encoding UTF8

-- ============================================================
-- GOLD vrstva – MovieLens (Seminár 9, Zadanie 1a)
-- Hviezdicová schéma. Grain: 1 riadok fact_rating = 1 hodnotenie
-- filmu používateľom v danom čase. Žánre sú uložené ako zoznam
-- v jednej premennej (bez bridge tabuľky) podľa zadania 6. týždňa.
-- Skript je idempotentný – DROP TABLE zabezpečí čistý prepočet.
-- ============================================================

CREATE SCHEMA IF NOT EXISTS gold;

DROP TABLE IF EXISTS gold.fact_rating;
DROP TABLE IF EXISTS gold.dim_user;
DROP TABLE IF EXISTS gold.dim_movie;
DROP TABLE IF EXISTS gold.dim_date;
DROP TABLE IF EXISTS gold.dim_time;

CREATE TABLE gold.dim_user (
    user_id     INT          PRIMARY KEY,
    gender      CHAR(1)      NOT NULL CHECK (gender IN ('M','F')),
    zip_code    VARCHAR(10),
    age_group   VARCHAR(20)  NOT NULL,
    occupation  VARCHAR(50)  NOT NULL
);

CREATE TABLE gold.dim_movie (
    movie_id      INT    PRIMARY KEY,
    title         TEXT   NOT NULL,
    release_year  INT,
    genre_list    TEXT
);

CREATE TABLE gold.dim_date (
    date_id     INT          PRIMARY KEY,      -- YYYYMMDD
    rated_at    DATE         NOT NULL UNIQUE,
    day         SMALLINT     NOT NULL,
    month       SMALLINT     NOT NULL,
    year        SMALLINT     NOT NULL,
    day_of_week SMALLINT     NOT NULL,
    day_name    TEXT         NOT NULL,
    week        SMALLINT     NOT NULL,
    month_name  TEXT         NOT NULL,
    quarter     SMALLINT     NOT NULL
);

CREATE TABLE gold.dim_time (
    time_id     INT          PRIMARY KEY,      -- HHMISS
    rated_time  TIME         NOT NULL,
    hour        SMALLINT     NOT NULL,
    minute      SMALLINT     NOT NULL,
    second      SMALLINT     NOT NULL,
    time_of_day TEXT         NOT NULL
);

CREATE TABLE gold.fact_rating (
    rating_id        INT            PRIMARY KEY,
    user_id          INT            NOT NULL REFERENCES gold.dim_user(user_id),
    movie_id         INT            NOT NULL REFERENCES gold.dim_movie(movie_id),
    date_id          INT            NOT NULL REFERENCES gold.dim_date(date_id),
    time_id          INT            NOT NULL REFERENCES gold.dim_time(time_id),
    rating           NUMERIC(2,1)   NOT NULL CHECK (rating BETWEEN 0.5 AND 5.0),
    rating_count     INT            NOT NULL,
    rating_percentage INT           NOT NULL
);

CREATE INDEX ON gold.fact_rating(user_id);
CREATE INDEX ON gold.fact_rating(movie_id);
CREATE INDEX ON gold.fact_rating(date_id);
CREATE INDEX ON gold.fact_rating(time_id);

-- 1) dim_user: pripojenie vekovej skupiny a povolania
INSERT INTO gold.dim_user (user_id, gender, zip_code, age_group, occupation)
SELECT
    u.user_id,
    u.gender,
    u.zip_code,
    COALESCE(a.age_group_name, 'unknown'),
    COALESCE(o.occupation_name, 'unknown')
FROM silver.stg_users u
LEFT JOIN silver.stg_age_groups a ON a.age_group_id = u.age
LEFT JOIN silver.stg_occupations o ON o.occupation_id = u.occupation_id;

-- 2) dim_movie: žánre agregované do jedného textu (napr. 'Action, Fantasy')
INSERT INTO gold.dim_movie (movie_id, title, release_year, genre_list)
SELECT
    m.movie_id,
    m.title,
    m.release_year,
    COALESCE(g.genres, 'unknown')
FROM silver.stg_movies m
LEFT JOIN (
    SELECT gm.movie_id, STRING_AGG(ge.genre_name, ', ' ORDER BY ge.genre_name) AS genres
    FROM silver.stg_genres_movies gm
    JOIN silver.stg_genres ge ON ge.genre_id = gm.genre_id
    GROUP BY gm.movie_id
) g ON g.movie_id = m.movie_id;

-- 3) dim_date: generovaný kalendár od prvej po poslednú hodnotenie (vrátane dní bez hodnotení)
INSERT INTO gold.dim_date
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
    d::DATE,
    EXTRACT(DAY    FROM d)::INT,
    EXTRACT(MONTH  FROM d)::INT,
    EXTRACT(YEAR   FROM d)::INT,
    EXTRACT(ISODOW FROM d)::INT,
    TRIM(TO_CHAR(d, 'Day')),
    EXTRACT(WEEK   FROM d)::INT,
    TRIM(TO_CHAR(d, 'Month')),
    EXTRACT(QUARTER FROM d)::INT
FROM GENERATE_SERIES(
    (SELECT MIN(rated_at)::DATE FROM silver.stg_ratings),
    (SELECT MAX(rated_at)::DATE FROM silver.stg_ratings),
    INTERVAL '1 day'
) AS gs(d);

-- 4) dim_time: všetky sekundy jedného dňa
INSERT INTO gold.dim_time
SELECT
    TO_CHAR(MAKE_INTERVAL(secs => sec), 'HH24MISS')::INT AS time_id,
    MAKE_TIME(sec / 3600, (sec / 60) % 60, sec % 60),
    sec / 3600,
    (sec / 60) % 60,
    sec % 60,
    CASE
        WHEN sec / 3600 BETWEEN 5  AND 11 THEN 'morning'
        WHEN sec / 3600 BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN sec / 3600 BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END
FROM GENERATE_SERIES(0, 86399) AS gs(sec);

-- 5) fact_rating: prirodzené kľúče nahrádzame odkazmi na dimenzie
INSERT INTO gold.fact_rating
SELECT
    r.rating_id,
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT AS time_id,
    r.rating,
    COUNT(*) OVER (PARTITION BY r.movie_id)::INT AS rating_count,
    (r.rating / 5 * 100)::INT AS rating_percentage
FROM silver.stg_ratings r
JOIN gold.dim_user  du ON du.user_id  = r.user_id
JOIN gold.dim_movie dm ON dm.movie_id = r.movie_id;

-- Kontrola výsledku
SELECT 'dim_user' AS table_name, count(*) FROM gold.dim_user
UNION ALL SELECT 'dim_movie', count(*) FROM gold.dim_movie
UNION ALL SELECT 'dim_date', count(*) FROM gold.dim_date
UNION ALL SELECT 'dim_time', count(*) FROM gold.dim_time
UNION ALL SELECT 'fact_rating', count(*) FROM gold.fact_rating;
