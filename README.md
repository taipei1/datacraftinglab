# Databázové technológie (FPVaI/KI/DT/22) — týždne 1–9

**Autor:** Egor Ilichev (7. skupina, streda 16:30)

Vetva `week-09` obsahuje riešenia z 1. a 4.–9. týždňa.

## Seminár 9 — manuálny ELT

- `week-09/README.md` — popis pipeline, spustenia a overenia výsledkov.
- Zadanie 1a (MovieLens): `week-09/1_ingestion.sql`, `week-09/2_staging.sql`,
  `week-09/3_transform.sql`; zdrojové CSV v `week-09/data/movielens/`.
- Zadanie 1b (Northwind): `week-09/1nw_ingestion.sql`, `week-09/2nw_staging.sql`,
  `week-09/3nw_transform.sql`; zdrojové CSV v `week-09/data/northwind/`.

Vrstvy bronze (TEXT + `_source_file`, `_loaded_at`), silver (pohľady s pretypovaním)
a gold (hviezdicová schéma). Fakty: 1 000 209 hodnotení MovieLens a 518 položiek
objednávok Northwind (tržba 386 424,23 USD).

## Predchádzajúce týždne

- `week-08/README.md`, `batch_streaming.ipynb`, `batch_streaming_orders.ipynb` — batch a streaming (seminár 8).
- `week-06/`, `seminar6_zadanie_1a/` … `seminar7_zadanie_1e/` — dátové sklady (semináre 6 a 7).
- `seminar3_zadanie_1a/`, `seminar3_zadanie_1b/` — testy zo seminára 3.
- `seminar5_zadanie_1a/`, `seminar5_zadanie_1b/`, `file_handling.ipynb`, `error_handling.ipynb` — seminár 5.
- `seminar4_zadanie_1c/`, `seminar4_zadanie_1d/`, `01_window_functions_retail.sql`, `02_window_functions.sql` — seminár 4.
- `01_create_tables.sql` … `04_subqueries.sql`, `docs/week-01-subqueries-14-rieseni.md` — 1. týždeň.
