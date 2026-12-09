# Seminár 5 — Zadanie 1b (validácia dát a spracovanie chýb)

**Stav:** notebook vypracovaný a spustený; výsledok nie je v repozitári.
**Čo je v zadaní:** bezpečné načítanie, audit datasetu, validačné pravidlá pre
`OrderID`, kategórie, čísla, dátumy a telefónne čísla, validačný report a
oddelenie čistých/zamietnutých záznamov.

## Kde je čo

- `zadania.md` — text zadania z Moodle.
- `../error_handling.ipynb` — riešenie (notebook s výstupmi).
- Vstup: `../sales_data_dirty.csv`.
- Výstupy: `../sales_data_clean.csv`, `../sales_data_rejected.csv`,
  `../validation_report.csv`.

## Ako spustiť

Notebook používa relatívne cesty, preto ho spúšťaj z koreňa repozitára:

```bash
.venv/bin/jupyter nbconvert --to notebook --execute error_handling.ipynb
```

## Commity

`60edbd1` — notebook, `8df2c51` — metadata, `6ec84f7` — výstupy.
