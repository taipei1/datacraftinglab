# Seminár 4 — Zadanie 1c (window functions, databáza retail)

**Stav:** test vyplnený 2026-10-18; výsledok nie je v repozitári.
**Rozsah:** 17 strán, 11 úloh.

## Kde je čo

- `zadania.md` — plné znenie testu a zadané odpovede.
- `../01_window_functions_retail.sql` — SQL riešenie všetkých 11 úloh
  (príprava tabuľky, `ROWS`/`RANGE`, `LAG`/`LEAD`, `NTILE`, `ROW_NUMBER`,
  `RANK`/`DENSE_RANK`).
- `../online_retail.csv` — zdrojové dáta (92 822 riadkov, oddeľovač `;`).

## Ako spustiť

Skript sa spúšťa po častiach (napr. v pgAdmin alebo VS Code):

1. spusti `CREATE DATABASE retail;`
2. pripoj sa k databáze `retail`;
3. spusti zvyšok skriptu — `CREATE TABLE retail_sales` a dotazy k úlohám;
4. importuj `online_retail.csv` cez pgAdmin (Import/Export Data).

## Commit

`ace2a3c` — week-04: window functions for retail and superstore (seminár 4).
