# Seminár 5 — Zadanie 1a (práca so súbormi: CSV, XLSX, Parquet)

**Stav:** notebook vypracovaný a spustený; výsledok nie je v repozitári.
**Čo je v zadaní:** načítanie a zápis CSV/XLSX/Parquet, schéma a metadáta
Parquet, row groups, column pruning, samostatné úlohy 1–6 nad Green Taxi dátami.

## Kde je čo

- `zadania.md` — text zadania z Moodle.
- `../file_handling.ipynb` — riešenie (notebook s výstupmi).
- Vstupy: `../sales_report.xlsx`, `../employees.csv`, `../sales_report+(1).csv`,
  `../green_tripdata_2024-01.parquet`, `../yellow_tripdata_2024-01.parquet`.
- Výstupy: `../west_region_sales.xlsx`, `../it_employees.csv`,
  `../high_salary.csv`, `../sales_report.parquet`, `../sales_report2.parquet`.

## Ako spustiť

Notebook používa relatívne cesty, preto ho spúšťaj z koreňa repozitára
(v `.venv` sú nainštalované `pandas`, `pyarrow`, `openpyxl`):

```bash
.venv/bin/jupyter nbconvert --to notebook --execute file_handling.ipynb
```

## Commity

`60edbd1` — notebook, `8df2c51` — metadata, `6ec84f7` — výstupy.
