# Seminár 5 — Zadanie 1b (validácia dát a spracovanie chýb)

Notebook je vypracovaný a spustený s uloženými výstupmi.

## Obsah

- `zadania.md` — text zadania.
- `../error_handling.ipynb` — riešenie (bezpečné načítanie, audit datasetu,
  validačné pravidlá pre `OrderID`, kategórie, čísla, dátumy a telefónne čísla,
  validačný report a oddelenie čistých/zamietnutých záznamov).
- Vstup: `../sales_data_dirty.csv`.
- Výstupy: `../sales_data_clean.csv`, `../sales_data_rejected.csv`,
  `../validation_report.csv`.

## Spustenie

Notebook používa relatívne cesty, preto ho spúšťaj z koreňa repozitára:

```bash
jupyter nbconvert --to notebook --execute error_handling.ipynb
```
