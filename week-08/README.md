# Týždeň 8 — batch, micro-batch a streaming (Seminár 8)

## Obsah

- `../batch_streaming.ipynb` — úlohy 1–8 nad MovieLens.
- `../batch_streaming_orders.ipynb` — úlohy 1–8 nad objednávkami Northwind.
- `../ratings.csv` — zdrojové dáta MovieLens (1 000 209 hodnotení).
- `../orders.csv` — zdrojové dáta Northwind (196 objednávok).

## Spustenie

Notebooky používajú relatívne cesty, preto ich spúšťaj z koreňa repozitára
s lokálnym PostgreSQL 16:

```bash
jupyter nbconvert --to notebook --execute batch_streaming.ipynb
jupyter nbconvert --to notebook --execute batch_streaming_orders.ipynb
```
