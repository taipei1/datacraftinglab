# movielens_dbt — dbt projekt pre MovieLens (Seminár 10, Zadanie 1c)

Štruktúra:

```
movielens_dbt/
├── dbt_project.yml
├── profiles.yml
├── ingestion/
│   ├── 1_ingestion.sql    # \COPY CSV do bronze (prevzaté z week-09)
│   └── data/              # 7 CSV súborov MovieLens
└── models/
    ├── sources.yml        # 7 zdrojových tabuliek bronze
    ├── staging/           # 7 modelov (stg_*.sql), source()
    ├── marts/             # dim_user, dim_movie, dim_date, dim_time,
    │                      # fact_rating – materializované ako tabuľky, ref()
    └── reporting/         # rpt_ratings_by_month, rpt_movie_ratings,
                           # rpt_ratings_by_age_group – pohľady
```

Spustenie:

```bash
createdb movielens_dbt
cd week-10/movielens_dbt
psql -h localhost -U postgres -d movielens_dbt -f ingestion/1_ingestion.sql
DBT_PROFILES_DIR=. ../../.venv/bin/dbt build
```

Výsledok overenia: `dbt build` — 15/15 modelov OK, faktová tabuľka
`dbt_marts.fact_rating` má 1 000 209 riadkov.
