# Seminár 5 — Zadanie 1a (práca so súbormi: CSV, XLSX, Parquet)

Notebook je vypracovaný a spustený s uloženými výstupmi.

## Obsah

- `zadania.md` — text zadania.
- `../file_handling.ipynb` — riešenie (načítanie a zápis CSV/XLSX/Parquet,
  schéma a metadáta Parquet, row groups, column pruning, úlohy 1–6 nad Green Taxi dátami).
- Vstupy: `../sales_report.xlsx`, `../employees.csv`, `../sales_report+(1).csv`,
  `../green_tripdata_2024-01.parquet`, `../yellow_tripdata_2024-01.parquet`.
- Výstupy: `../west_region_sales.xlsx`, `../it_employees.csv`,
  `../high_salary.csv`, `../sales_report.parquet`, `../sales_report2.parquet`.

## Spustenie

Notebook používa relatívne cesty, preto ho spúšťaj z koreňa repozitára
(v prostredí s knižnicami `pandas`, `pyarrow`, `openpyxl`):

```bash
jupyter nbconvert --to notebook --execute file_handling.ipynb
```
