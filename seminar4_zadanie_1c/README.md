# Seminár 4 — Zadanie 1c (window functions, databáza retail)

## Obsah

- `zadania.md` — znenie testu a zadané odpovede.
- `../01_window_functions_retail.sql` — SQL riešenie všetkých 11 úloh
  (príprava tabuľky, `ROWS`/`RANGE`, `LAG`/`LEAD`, `NTILE`, `ROW_NUMBER`,
  `RANK`/`DENSE_RANK`).
- `../online_retail.csv` — zdrojové dáta (92 822 riadkov, oddeľovač `;`).

## Spustenie

Skript sa spúšťa po častiach (napr. v pgAdmin alebo VS Code):

1. spusti `CREATE DATABASE retail;`
2. pripoj sa k databáze `retail`;
3. spusti zvyšok skriptu — `CREATE TABLE retail_sales` a dotazy k úlohám;
4. importuj `online_retail.csv` cez pgAdmin (Import/Export Data).
