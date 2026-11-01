# Databázové technológie (FPVaI/KI/DT/22) — týždne 1, 4 a 5

**Autor:** Egor Ilichev (7. skupina, streda 16:30)

Vetva `week-05` obsahuje riešenia z 1. týždňa, seminára 4 a seminára 5.

## Seminár 5 — práca so súbormi a validácia dát

- `file_handling.ipynb` — načítanie a zápis CSV, XLSX a Parquet, schéma a metadáta
  Parquet súboru, row groups, column pruning, úlohy 1–6 nad Green Taxi dátami.
- `error_handling.ipynb` — bezpečné načítanie, audit datasetu, validačné pravidlá
  pre `OrderID`, kategórie, čísla, dátumy a telefónne čísla, validačný report,
  oddelenie čistých a zamietnutých záznamov.
- `seminar5_zadanie_1a/` — zadanie a popis riešenia úlohy 1a.
- `seminar5_zadanie_1b/` — zadanie a popis riešenia úlohy 1b.

Vstupy: `sales_report.xlsx`, `employees.csv`, `sales_report+(1).csv`,
`sales_data_dirty.csv`, `green_tripdata_2024-01.parquet`, `yellow_tripdata_2024-01.parquet`.

Výstupy: `west_region_sales.xlsx`, `it_employees.csv`, `high_salary.csv`,
`sales_report.parquet`, `sales_report2.parquet`, `sales_data_clean.csv`,
`sales_data_rejected.csv`, `validation_report.csv`.

## Seminár 4 — window functions

- `01_window_functions_retail.sql`, `02_window_functions.sql` — riešenia pre retail a superstore.
- `online_retail.csv` — zdrojové dáta retail.
- `seminar4_zadanie_1c/`, `seminar4_zadanie_1d/` — zadania a popisy riešení.

## Týždeň 1 — SQL základy

- `01_create_tables.sql`, `02_joins.sql`, `03_aggregations.sql`, `04_subqueries.sql`
  a dátové súbory Northwind a FlourMills.
- `docs/week-01-subqueries-14-rieseni.md` — riešenia 14 poddotazov.
