# Týždeň 8 — batch, micro-batch a streaming (Seminár 8)

**Stav:** oba notebooky odovzdané v Moodle 15. 11. 2026
(`Odoslané na hodnotenie`); výsledok nie je v repozitári.

## Kde je čo

- `../batch_streaming.ipynb` — úlohy 1–8 nad MovieLens.
- `../batch_streaming_orders.ipynb` — úlohy 1–8 nad objednávkami Northwind.
- `../ratings.csv` — zdrojové dáta MovieLens (1 000 209 hodnotení).
- `../orders.csv` — zdrojové dáta Northwind (196 objednávok).
- `../dialogs/2026-11-15-seminar-8-batch-streaming.md` — priebeh a výsledné čísla.

## Ako spustiť

Notebooky používajú relatívne cesty, preto ich spúšťaj z koreňa repozitára
s lokálnym PostgreSQL 16:

```bash
.venv/bin/jupyter nbconvert --to notebook --execute batch_streaming.ipynb
.venv/bin/jupyter nbconvert --to notebook --execute batch_streaming_orders.ipynb
```

## Commity

`c9084ac` — notebooky, `90e5fcc` — README a poznámky.
