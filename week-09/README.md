# Week 09 — manuálny ELT (Seminár 9)

**Stav:** 1a — test ukončený 29. 11. 2026, čaká na hodnotenie; 1b — odoslané
na hodnotenie. **Commit:** `aabaa85`.

Dve pipelines v jednej vetve:

| Úloha | Databáza | Skripty | Poznámka |
|---|---|---|---|
| Zadanie 1a | `movielens_elt` | `1_ingestion.sql`, `2_staging.sql`, `3_transform.sql` | 7 zdrojov MovieLens, fakt 1 000 209 riadkov |
| Zadanie 1b | `northwind_elt` | `1nw_ingestion.sql`, `2nw_staging.sql`, `3nw_transform.sql` | 8 zdrojov Northwind z Datasetu kurzu, fakt 518 riadkov |

Vrstvy: `bronze` (TEXT + `_source_file`, `_loaded_at`, `\COPY` v transakcii po `TRUNCATE`),
`silver` (pohľady, `TRIM` + pretypovanie), `gold` (hviezdicová schéma, dimenzie + fakt).
Northwind gold vychádza zo snehovej vločky zo Seminára 7 Zadanie 1d – kategória,
dodávateľ a geografia sú v dimenziách ako atribúty.

CSV súbory sú v `data/movielens/` a `data/northwind/`; príkazy `\COPY` v skriptoch
používajú tieto relatívne cesty, takže skripty sa spúšťajú z koreňa repozitára:

```bash
createdb movielens_elt && createdb northwind_elt
psql -h localhost -U postgres -d movielens_elt -f week-09/1_ingestion.sql
psql -h localhost -U postgres -d movielens_elt -f week-09/2_staging.sql
psql -h localhost -U postgres -d movielens_elt -f week-09/3_transform.sql
psql -h localhost -U postgres -d northwind_elt -f week-09/1nw_ingestion.sql
psql -h localhost -U postgres -d northwind_elt -f week-09/2nw_staging.sql
psql -h localhost -U postgres -d northwind_elt -f week-09/3nw_transform.sql
```

Overenie: MovieLens – ratings 1 000 209, users 6 040, movies 3 883, dim_date 1 039,
dim_time 86 400; Northwind – 196 objednávok, 518 položiek, tržba 386 424,23 USD.
Zadania v Moodle: 1a `https://edu.ukf.sk/mod/quiz/view.php?id=294729`,
1b `https://edu.ukf.sk/mod/assign/view.php?id=294731`.
