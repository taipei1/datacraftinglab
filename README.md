# Datacraftinglab

**Статус:** active  
**Профиль:** research  
**Категория:** study  
**Следующий шаг:** дождаться оценок в Moodle за Seminár 9 (1a, 1b) и Seminár 10 (1c, 1d); при замечаниях — править скрипты/модели и перезалить. Семестровый проект открывается 01.12.2026, сдача до 10.01.2027.

Repozitár k predmetu Databázové technológie (FPVaI/KI/DT/22) — týždne 1–10.

## Vetva week-01

Obsahuje SQL skripty a dátové súbory k cvičeniam 1. týždňa:

```
week-01
│
├── 01_create_tables.sql
├── 02_joins.sql
├── 03_aggregations.sql
├── 04_subqueries.sql
│
├── customers.csv
├── orders.csv
├── products.csv
└── FlourMills_Sales_2022_2024.csv
```

- `01_create_tables.sql` — vytvorenie databázy Northwind a tabuliek (Customers, Orders, Products, OrderDetails, ...).
- `02_joins.sql` — spájanie tabuliek (JOIN, LEFT JOIN).
- `03_aggregations.sql` — agregácie a zoskupovanie (GROUP BY, HAVING).
- `04_subqueries.sql` — vnorené dotazy k databáze `datacraftinglab_db`, tabuľka `flourmills_sales` (CREATE DATABASE/TABLE + 14 úloh).
- `northwind_data.sql` — vkladané dáta Northwind (INSERT).
- `FlourMills_Sales_2022_2024.csv` — zdrojové dáta k tabuľke `flourmills_sales` (10 000 záznamov).

Dátové súbory sú v repozitári zámerne, aby bolo možné databázy a riešenia znovu vytvoriť.

## Vetva week-04

Obsahuje SQL skripty a dátové súbory k cvičeniam 4. týždňa:

```
week-04
│
├── 01_window_functions_retail.sql
├── 02_window_functions.sql
│
└── online_retail.csv
```

- `01_window_functions_retail.sql` — window functions nad databázou `retail` (tabuľka `retail_sales`,
  11 úloh: príprava tabuľky, rámce RANGE, LAG/LEAD, NTILE, ROW_NUMBER, RANK/DENSE_RANK).
- `02_window_functions.sql` — window functions nad databázou `superstore` (tabuľky `customers`,
  `orders`, `products`, 8 úloh).
- `online_retail.csv` — zdrojové dáta k tabuľke `retail_sales` (92 822 záznamov, oddeľovač `;`).

Archív zadania: `seminar4_zadanie_1c/`, `seminar4_zadanie_1d/`.

## Vetva week-05

Obsahuje notebooky a dátové súbory k cvičeniam 5. týždňa:

```
week-05
│
├── file_handling.ipynb            práca so súbormi (Excel, CSV, Parquet)
├── error_handling.ipynb           validácia dát a spracovanie chýb
│
├── sales_report.xlsx              vstup – Excel
├── employees.csv                  vstup – CSV
├── sales_report+(1).csv           vstup – CSV pre Parquet
├── sales_data_dirty.csv           vstup – nekonzistentné dáta
│
├── west_region_sales.xlsx         výstup (filtrácia regiónu West)
├── it_employees.csv               výstup (IT oddelenie)
├── high_salary.csv                výstup (nadpriemerné platy)
├── sales_report.parquet           výstup (CSV → Parquet)
├── sales_report2.parquet          výstup (nový Parquet dataset)
├── sales_data_clean.csv           výstup validácie – čisté dáta
├── sales_data_rejected.csv        výstup validácie – zamietnuté záznamy
├── validation_report.csv          výstup validácie – prehľad pravidiel
│
├── green_tripdata_2024-01.parquet pridelený NYC Green Taxi dataset
└── yellow_tripdata_2024-01.parquet NYC Yellow Taxi dataset
```

- `file_handling.ipynb` — načítanie a zápis CSV, XLSX a Parquet, schéma a metadáta
  Parquet súboru, row groups, column pruning, samostatné úlohy 1–6 nad Green Taxi dátami.
- `error_handling.ipynb` — bezpečné načítanie, audit datasetu, validačné pravidlá pre
  OrderID, kategórie, čísla, dátumy a telefónne čísla, validačný report, oddelenie
  čistých a zamietnutých záznamov.

## Vetva week-08

Obsahuje notebooky a dátové súbory k cvičeniam 8. týždňa (batch a streaming spracovanie dát):

```
week-08
│
├── batch_streaming.ipynb          úlohy 1–8 nad MovieLens
├── batch_streaming_orders.ipynb   úlohy 1–8 nad objednávkami Northwind
│
├── ratings.csv                    zdrojové dáta MovieLens (1 000 209 hodnotení)
└── orders.csv                     zdrojové dáta Northwind (196 objednávok)
```

- `batch_streaming.ipynb` — časová distribúcia ratingov, rozdelenie na historickú časť
  a nové udalosti (`CUTOFF = 2001-01-01`), uloženie do PostgreSQL, batch metrika,
  simulácia micro-batch a event streamingu, grafy a porovnanie času prvého výsledku.
- `batch_streaming_orders.ipynb` — rovnaké kroky samostatne nad `orders.csv`:
  podiel objednávok dopravcu 3, spoločná vzorka 44 objednávok, simulácia oboch
  prístupov a porovnanie s batch výsledkom.

## Vetva week-09

Manuálny ELT (Seminár 9): `1_ingestion.sql`, `2_staging.sql`, `3_transform.sql`
(MovieLens, Zadanie 1a) a `1nw_ingestion.sql`, `2nw_staging.sql`, `3nw_transform.sql`
(Northwind, Zadanie 1b). Vrstvy bronze/silver/gold, zdrojové CSV v `data/movielens/`
a `data/northwind/`. Fakty: 1 000 209 hodnotení a 518 položiek objednávok.
Podrobnosti — `week-09/README.md`. Zadania a datasety — `research/moodle/week-09-10/`.

## Vetva week-10

Dve dbt pipelines (Týždeň 9 a 10 – Transformácia dát a modelovanie v dbt):

```
week-10
├── movielens_dbt/        # Zadanie 1c: staging (7), marts (5), reporting (3)
├── northwind_dbt/        # Zadanie 1d: staging (8), marts (6), reporting (3)
├── northwind_dbt.zip     # archív projektu na odovzdanie v Moodle
└── research/…            # zadania a datasety (vo vetve week-09)
```

- `movielens_dbt` — `dbt build` 16/16 modelov OK, fakt 1 000 209 riadkov.
- `northwind_dbt` — `dbt build` 17/17 modelov OK, fakt 518 riadkov, tržba 386 424,23 USD.
- `northwind_dbt/reporting/README.md` a `northwind_reporting.html` — 3 grafy
  (tržby podľa mesiaca, top produkty, krajiny) s SQL dotazmi a interpretáciou.

Všetky štyri zadania (1a, 1b, 1c, 1d) sú odovzdané v Moodle; testy 1a a 1c boli
ukončené 29.11.2026 a čakajú na hodnotenie.

## Odovzdanie 29.11.2026

| Zadanie | Moodle | Stav | Súbory |
|---|---|---|---|
| Seminár 9 – 1a | quiz 294729 | ukončený, čaká na hodnotenie | 3 SQL skripty vo vetve `week-09` |
| Seminár 9 – 1b | assign 294731 | Odoslané na hodnotenie | 3 SQL skripty (md5 overené po stiahnutí) |
| Seminár 10 – 1c | quiz 294965 | ukončený, čaká na hodnotenie | dbt projekt vo vetve `week-10` |
| Seminár 10 – 1d | assign 294966 | Odoslané na hodnotenie, 8 dní včas | `northwind_dbt.zip` + HTML report (md5 overené) |
