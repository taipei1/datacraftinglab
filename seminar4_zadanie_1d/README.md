# Seminár 4 — Zadanie 1d (window functions, databáza superstore)

**Stav:** test vyplnený 2026-10-18; výsledok nie je v repozitári.
**Rozsah:** 9 strán, 8 úloh.

## Kde je čo

- `zadania.md` — plné znenie testu a zadané odpovede.
- `../02_window_functions.sql` — SQL riešenie všetkých 8 úloh
  (`ROW_NUMBER`, `RANK`/`DENSE_RANK`, `NTILE`, `LAG`/`LEAD`, `SUM OVER`).
- `../customers.csv`, `../orders.csv`, `../products.csv` — zdrojové tabuľky.

## Ako spustiť

Skript predpokladá existujúcu databázu `superstore` s tabuľkami
`customers`, `orders` a `products` (vytvorené v predchádzajúcich cvičeniach).
Potom:

```bash
psql -h localhost -U postgres -d superstore -f ../02_window_functions.sql
```

## Commit

`ace2a3c` — week-04: window functions for retail and superstore (seminár 4).
