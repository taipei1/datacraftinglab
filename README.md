# Databázové technológie (FPVaI/KI/DT/22) — týždne 1–8

**Autor:** Egor Ilichev (7. skupina, streda 16:30)

Vetva `week-08` obsahuje riešenia z 1. a 4.–8. týždňa.

## Seminár 8 — batch, micro-batch a streaming

- `week-08/README.md` — popis zadania a spustenia notebookov.
- `batch_streaming.ipynb` — úlohy 1–8 nad MovieLens: časová distribúcia
  ratingov, rozdelenie na historickú časť a nové udalosti (`CUTOFF = 2001-01-01`),
  uloženie do PostgreSQL, batch metrika, simulácia micro-batch a event
  streamingu, grafy a porovnanie času prvého výsledku.
- `batch_streaming_orders.ipynb` — rovnaké kroky nad objednávkami Northwind:
  podiel objednávok dopravcu 3, spoločná vzorka 44 objednávok, simulácia oboch
  prístupov a porovnanie s batch výsledkom.
- `ratings.csv` — zdrojové dáta MovieLens (1 000 209 hodnotení).
- `orders.csv` — zdrojové dáta Northwind (196 objednávok).

## Predchádzajúce týždne

- `week-06/`, `seminar6_zadanie_1a/` … `seminar7_zadanie_1e/` — dátové sklady,
  hviezdicové a snehové modely (semináre 6 a 7).
- `seminar3_zadanie_1a/`, `seminar3_zadanie_1b/` — testy zo seminára 3.
- `seminar5_zadanie_1a/`, `seminar5_zadanie_1b/`, `file_handling.ipynb`,
  `error_handling.ipynb` — práca so súbormi a validácia dát (seminár 5).
- `seminar4_zadanie_1c/`, `seminar4_zadanie_1d/`, `01_window_functions_retail.sql`,
  `02_window_functions.sql` — window functions (seminár 4).
- `01_create_tables.sql` … `04_subqueries.sql`, `docs/week-01-subqueries-14-rieseni.md`
  — SQL základy 1. týždňa.
