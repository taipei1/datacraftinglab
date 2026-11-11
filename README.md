# Databázové technológie (FPVaI/KI/DT/22) — týždne 1–7

**Autor:** Egor Ilichev (7. skupina, streda 16:30)

Vetva `week-06` obsahuje riešenia z 1. a 4.–7. týždňa vrátane testov zo seminára 3.

## Seminár 6 a 7 — dátové sklady a dimenzionálne modely

- `week-06/README.md` — poznámky k dátovým skladom (OLTP/OLAP, hviezda vs.
  snehová vločka, faktové tabuľky, SCD, upsert) a popis riešení.
- `week-06/MovieLens/`, `week-06/Chinook/`, `week-06/Northwind/` — zdrojové
  dáta, ERD a DDL modely.
- `seminar6_zadanie_1a/` — MovieLens: hviezdicová schéma (`fact_rating`,
  `dim_date`, `dim_user`, `dim_movie`, `dim_genre` a bridge `bridge_movie_genre`).
- `seminar6_zadanie_1b/` — Chinook: hviezdicová schéma (`fact_invoice_line`).
- `seminar6_zadanie_1c/` — Northwind: hviezdicová schéma (`fact_order_line`).
- `seminar7_zadanie_1d/` — Northwind: snehová vločka s normalizovanou geografiou
  a dimenziou kategórie.
- `seminar7_zadanie_1e/` — Pagila: snehová vločka s bridge tabuľkou
  `bridge_film_category`.

## Seminár 3 — testy

- `seminar3_zadanie_1a/` — VIEW, indexy, EXPLAIN, uložené procedúry.
- `seminar3_zadanie_1b/` — CTE, window functions, `WITH RECURSIVE`.

## Predchádzajúce týždne

- `seminar5_zadanie_1a/`, `seminar5_zadanie_1b/`, `file_handling.ipynb`,
  `error_handling.ipynb` — práca so súbormi a validácia dát (seminár 5).
- `seminar4_zadanie_1c/`, `seminar4_zadanie_1d/`, `01_window_functions_retail.sql`,
  `02_window_functions.sql` — window functions (seminár 4).
- `01_create_tables.sql` … `04_subqueries.sql`, `docs/week-01-subqueries-14-rieseni.md`
  — SQL základy 1. týždňa.
