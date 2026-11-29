# Týždeň 10 — transformácie a modelovanie v dbt (Seminár 10)

## Zadania

| Zadanie | Projekt | Výsledok |
|---|---|---|
| 1c — MovieLens | `movielens_dbt/` | `dbt build` 15/15 modelov OK, fakt 1 000 209 riadkov |
| 1d — Northwind | `northwind_dbt/` | `dbt build` 17/17 modelov OK, fakt 518 riadkov, tržba 386 424,23 USD |

- `movielens_dbt/README.md` — štruktúra, spustenie, výsledky.
- `northwind_dbt/README.md` — štruktúra, spustenie, výsledky.
- `northwind_dbt/reporting/README.md` — 3 grafy s SQL a interpretáciou.
- `northwind_dbt.zip` — archív projektu na odovzdanie.

## Spustenie

```bash
createdb movielens_dbt
cd week-10/movielens_dbt
psql -h localhost -U postgres -d movielens_dbt -f ingestion/1_ingestion.sql
DBT_PROFILES_DIR=. dbt build
```

Rovnaký postup pre `northwind_dbt` (`createdb northwind_dbt`,
`ingestion/1nw_ingestion.sql`).
