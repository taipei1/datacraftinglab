# Databázové technológie (FPVaI/KI/DT/22) — Datacraftinglab

**Autor:** Egor Ilichev (7. skupina, streda 16:30)  
**Predmet:** Databázové technológie (FPVaI/KI/DT/22), 2026/2027

Repozitár obsahuje riešenia cvičení, praktických testov a semestrálneho projektu
z predmetu Databázové technológie. Vetva `main` obsahuje kompletný semester;
vetvy `week-*` sú snapshoty stavu po jednotlivých týždňoch.

## Prehľad zadaní

| # | Zadanie | Téma | Riešenie |
|---|---|---|---|
| 1 | Týždeň 1 | SQL základy: tabuľky, JOIN, agregácie, poddotazy | [`01_create_tables.sql`](01_create_tables.sql), [`02_joins.sql`](02_joins.sql), [`03_aggregations.sql`](03_aggregations.sql), [`04_subqueries.sql`](04_subqueries.sql), [`docs/week-01-subqueries-14-rieseni.md`](docs/week-01-subqueries-14-rieseni.md) |
| 2 | Seminár 3 — 1a | VIEW, indexy, uložené procedúry | [`seminar3_zadanie_1a/`](seminar3_zadanie_1a/), [`zadania.md`](seminar3_zadanie_1a/zadania.md) |
| 3 | Seminár 3 — 1b | CTE, window functions, `WITH RECURSIVE` | [`seminar3_zadanie_1b/`](seminar3_zadanie_1b/), [`zadania.md`](seminar3_zadanie_1b/zadania.md) |
| 4 | Seminár 4 — 1c | Window functions, databáza retail | [`seminar4_zadanie_1c/README.md`](seminar4_zadanie_1c/README.md), [`01_window_functions_retail.sql`](01_window_functions_retail.sql) |
| 5 | Seminár 4 — 1d | Window functions, databáza superstore | [`seminar4_zadanie_1d/README.md`](seminar4_zadanie_1d/README.md), [`02_window_functions.sql`](02_window_functions.sql) |
| 6 | Seminár 5 — 1a | Práca so súbormi: CSV, XLSX, Parquet | [`seminar5_zadanie_1a/README.md`](seminar5_zadanie_1a/README.md), [`file_handling.ipynb`](file_handling.ipynb) |
| 7 | Seminár 5 — 1b | Validácia dát a spracovanie chýb | [`seminar5_zadanie_1b/README.md`](seminar5_zadanie_1b/README.md), [`error_handling.ipynb`](error_handling.ipynb) |
| 8 | Seminár 6 — 1a | Dátový sklad: MovieLens (hviezda) | [`seminar6_zadanie_1a/README.md`](seminar6_zadanie_1a/README.md), [`movielens_ddl.sql`](seminar6_zadanie_1a/movielens_ddl.sql) |
| 9 | Seminár 6 — 1b | Dátový sklad: Chinook (hviezda) | [`seminar6_zadanie_1b/README.md`](seminar6_zadanie_1b/README.md), [`chinook_ddl.sql`](seminar6_zadanie_1b/chinook_ddl.sql) |
| 10 | Seminár 6 — 1c | Dátový sklad: Northwind (hviezda) | [`seminar6_zadanie_1c/README.md`](seminar6_zadanie_1c/README.md), [`northwind_ddl.sql`](seminar6_zadanie_1c/northwind_ddl.sql) |
| 11 | Seminár 7 — 1d | Northwind (snehová vločka) | [`seminar7_zadanie_1d/README.md`](seminar7_zadanie_1d/README.md), [`northwind_snowflake_ddl.sql`](seminar7_zadanie_1d/northwind_snowflake_ddl.sql) |
| 12 | Seminár 7 — 1e | Pagila (snehová vločka) | [`seminar7_zadanie_1e/README.md`](seminar7_zadanie_1e/README.md), [`pagila_snowflake_ddl.sql`](seminar7_zadanie_1e/pagila_snowflake_ddl.sql) |
| 13 | Seminár 8 — MovieLens | Batch, micro-batch a streaming | [`week-08/README.md`](week-08/README.md), [`batch_streaming.ipynb`](batch_streaming.ipynb) |
| 14 | Seminár 8 — Northwind | Batch, micro-batch a streaming (orders) | [`batch_streaming_orders.ipynb`](batch_streaming_orders.ipynb) |
| 15 | Seminár 9 — 1a | Manuálne ELT: MovieLens | [`week-09/README.md`](week-09/README.md), [`week-09/1_ingestion.sql`](week-09/1_ingestion.sql) |
| 16 | Seminár 9 — 1b | Manuálne ELT: Northwind | [`week-09/1nw_ingestion.sql`](week-09/1nw_ingestion.sql), [`week-09/3nw_transform.sql`](week-09/3nw_transform.sql) |
| 17 | Seminár 10 — 1c | dbt: MovieLens | [`week-10/README.md`](week-10/README.md), [`week-10/movielens_dbt/`](week-10/movielens_dbt/) |
| 18 | Seminár 10 — 1d | dbt: Northwind + reporting | [`week-10/northwind_dbt/`](week-10/northwind_dbt/), [`reporting/README.md`](week-10/northwind_dbt/reporting/README.md) |
| 19 | Seminár 11 — 1b | AmazonBooks: ELT pipeline v dbt | [`week-11/amazonbooks_dbt/README.md`](week-11/amazonbooks_dbt/README.md) |
| 20 | Semestrálny projekt | Northwind: ELT, dbt, Star Schema, reporting | [`semester-project/northwind_dbt/README.md`](semester-project/northwind_dbt/README.md) |

## Štruktúra repozitára

```
.
├── README.md                      # prehľad repozitára a zadaní
├── docs/                          # doplňujúce riešenia a poznámky
│
├── 01_create_tables.sql           # týždeň 1 — SQL základy
├── 02_joins.sql
├── 03_aggregations.sql
├── 04_subqueries.sql
├── northwind_data.sql
├── customers.csv
├── orders.csv
├── products.csv
├── FlourMills_Sales_2022_2024.csv
│
├── 01_window_functions_retail.sql # seminár 4 — window functions
├── 02_window_functions.sql
├── online_retail.csv
├── file_handling.ipynb            # seminár 5 — práca so súbormi
├── error_handling.ipynb           # seminár 5 — validácia dát
├── sales_data_*.csv
├── sales_report*.xlsx / .parquet / .csv
├── validation_report.csv
├── batch_streaming.ipynb          # seminár 8 — batch a streaming
├── batch_streaming_orders.ipynb
├── ratings.csv
│
├── seminar3_zadanie_1a/           # test: VIEW, indexy, procedúry
├── seminar3_zadanie_1b/           # test: CTE, window functions, recursive
├── seminar4_zadanie_1c/           # retail
├── seminar4_zadanie_1d/           # superstore
├── seminar5_zadanie_1a/           # file handling
├── seminar5_zadanie_1b/           # error handling
├── seminar6_zadanie_1a/           # MovieLens — hviezda
├── seminar6_zadanie_1b/           # Chinook — hviezda
├── seminar6_zadanie_1c/           # Northwind — hviezda
├── seminar7_zadanie_1d/           # Northwind — snehová vločka
├── seminar7_zadanie_1e/           # Pagila — snehová vločka
├── week-06/                       # zdrojové dáta a ERD pre dimenzionálne modely
├── week-08/                       # popis notebookov seminára 8
├── week-09/                       # manuálne ELT skripty + CSV dáta
├── week-10/                       # dbt projekty MovieLens a Northwind
├── week-11/                       # dbt projekt AmazonBooks
└── semester-project/              # semestrálny projekt Northwind (dbt)
    └── northwind_dbt/
```

Súbory seminárov 4, 5 a 8 sú v koreni zámerne: notebooky používajú relatívne
cesty a zadania vyžadovali túto štruktúru.

## Vetvy

| Vetva | Obsah |
|---|---|
| `main` | kompletný semester vrátane semestrálneho projektu |
| `week-01` | SQL základy z 1. týždňa |
| `week-04` | window functions (retail, superstore) |
| `week-05` | notebooky pre prácu so súbormi a validáciu dát |
| `week-06` | testy zo seminára 3, dimenzionálne modely (seminár 6 a 7) |
| `week-08` | batch a streaming spracovanie dát |
| `week-09` | manuálne ELT pipelines |
| `week-10` | dbt projekty pre MovieLens a Northwind |

## Spustenie

SQL skripty sú určené pre PostgreSQL 16. Spúšťajú sa z koreňa repozitára
(prípadne z príslušného priečinka projektu):

```bash
psql -h localhost -U postgres -d <databaza> -f <skript.sql>
```

Notebooky používajú relatívne cesty k dátam, preto ich spúšťaj z koreňa repozitára:

```bash
jupyter nbconvert --to notebook --execute file_handling.ipynb
jupyter nbconvert --to notebook --execute error_handling.ipynb
jupyter nbconvert --to notebook --execute batch_streaming.ipynb
jupyter nbconvert --to notebook --execute batch_streaming_orders.ipynb
```

dbt projekty (MovieLens, Northwind, AmazonBooks, semestrálny projekt) sa spúšťajú
z príslušného priečinka s lokálnym `profiles.yml`:

```bash
cd week-10/movielens_dbt
DBT_PROFILES_DIR=. dbt build
```

Podrobné príkazy, štruktúra modelov a výsledky sú v `README.md` jednotlivých projektov.

## Dáta

V repozitári sú aj zdrojové CSV, XLSX a Parquet súbory, aby bolo možné všetky
úlohy a projekty znovu spustiť. Niektoré datasety sa opakujú v priečinkoch
jednotlivých týždňov zámerne — každý projekt má byť samostatne reprodukovateľný.

## Semestrálny projekt

Semestrálny projekt je v [`semester-project/northwind_dbt/`](semester-project/northwind_dbt/):
ELT pipeline pre Northwind v PostgreSQL pomocou dbt (bronze → staging → marts →
reporting), Star Schema s 5 dimenziami a faktovou tabuľkou `fact_order_line`,
SCD Type 2 pre zákazníkov a 6 vizualizácií. Súčasťou je kompletná dokumentácia,
ERD zdrojových dát a diagram dimenzionálneho modelu.

## Autor

Egor Ilichev — 7. skupina (streda 16:30), Databázové technológie 2026/2027.
