# AmazonBooks – ELT pipeline pomocou dbt (Seminár 11, Zadanie 1b)

**Predmet:** Databázové technológie (FPVaI/KI/DT/22), 2026/2027
**Autor:** Egor Ilichev, 7. skupina (streda 16:30)
**GitHub repozitár:** <https://github.com/taipei1/datacraftinglab>
**Projekt:** `week-11/amazonbooks_dbt/`

Projekt implementuje kompletnú ELT pipeline nad datasetom **AmazonBooks**
(5 CSV súborov). Dáta sa načítajú do PostgreSQL do bronze vrstvy, dbt ich
vyčistí v staging (silver) vrstve a transformuje do dimenzionálneho modelu
**Star Schema** (gold). Nad reporting vrstvou je vytvorených 5 vizualizácií.

---

## 1. Zdrojové dáta a ERD

Dataset obsahuje 5 tabuliek:

| Tabuľka | Riadkov | Význam |
|---|---:|---|
| `books` | 271 379 | Knihy: ISBN, názov, autor, rok vydania, vydavateľ. |
| `users` | 278 858 | Používatelia: meno, vek, pohlavie, povolanie, vzdelanie. |
| `ratings` | 10 000 | Hodnotenia kníh (1–5) s časovou pečiatkou. |
| `occupations` | 25 | Číselník povolaní. |
| `education_levels` | 5 | Číselník vzdelania. |

Zdrojové ERD:

![ERD zdrojových dát](docs/source_erd.png)

Vzťahy: `ratings.userId → users.userId`, `ratings.ISBN → books.ISBN`,
`users.occupationId → occupations.occupationId`,
`users.educationId → education_levels.educationId`.

**Kvalita dát:** 10 000 hodnotení používa škálu 1–5, všetky referencie
`userId` a `ISBN` existujú. V `books` je 1 duplicitné ISBN (odstránené
v staging vrstve), 4 619 kníh má rok `0` (interpretovaný ako neznámy)
a 2 knihy majú prázdneho vydavateľa (nahradený hodnotou `unknown`).
Súbor `books.csv` obsahuje 4 riadky v kódovaní Windows-1252 – skript
`ingestion/prepare_csv.py` ich normalizuje na UTF-8.

---

## 2. Dimenzionálny model

![Star Schema](docs/star_schema.png)

**Faktová tabuľka `fact_rating`**

- **Zrno:** jeden riadok = jedno hodnotenie knihy.
- **Primárny kľúč:** `rating_id` (vygenerovaný cez `ROW_NUMBER`).
- **Cudzie kľúče:** `date_id`, `user_id`, `isbn`.
- **Metriky:** `rating` (1–5), `book_avg_rating`, `user_rating_count`,
  `rating_rank`.

**Dimenzie**

| Dimenzia | SCD typ | Obsah |
|---|---|---|
| `dim_date` | Typ 0 | Kalendár pre roky 2020–2022, generovaný cez `GENERATE_SERIES`. |
| `dim_book` | Typ 1 | ISBN, názov, autor, rok vydania, dekáda, vydavateľ. |
| `dim_user` | Typ 2 | Aktuálna verzia používateľa: meno, vek, veková skupina, pohlavie, povolanie, vzdelanie. |
| `dim_user_history` | Typ 2 | Celá história zmien používateľských atribútov. |

SCD Type 2 je implementovaný dbt snapshotom `user_snapshot` (stratégia
`check` na meno, vek, pohlavie, povolanie a vzdelanie). Keďže je dataset
statický, snapshot má zatiaľ 278 858 aktuálnych verzií; mechanizmus je
pripravený na ďalšie načítania.

**Window functions vo faktovej tabuľke:**

```sql
ROW_NUMBER() OVER (ORDER BY rating_ts, user_id, isbn) AS rating_id,
AVG(rating) OVER (PARTITION BY isbn)                 AS book_avg_rating,
COUNT(*) OVER (PARTITION BY user_id)                 AS user_rating_count,
RANK() OVER (PARTITION BY isbn ORDER BY rating DESC) AS rating_rank
```

---

## 3. ELT proces

### Extract

Skript `ingestion/1ab_ingestion.sql` vytvorí schému `bronze`, tabuľky
s textovými stĺpcami a naplní ich príkazom `\COPY`:

```sql
\COPY bronze.ratings (isbn, user_id, rating, rating_ts)
FROM 'ingestion/data/ratings.csv'
WITH (FORMAT csv, DELIMITER ',', HEADER true)
```

### Load

```bash
DBT_PROFILES_DIR=. dbt build
```

Materializácie: staging = `view` (`dbt_staging`), marts = `table`
(`dbt_marts`), reporting = `view` (`dbt_reporting`), snapshot =
`table` (`snapshots`).

### Transform

Staging modely robia `TRIM`, pretypovanie a deduplikáciu. Príklad pre knihy:

```sql
WITH ranked AS (
    SELECT
        TRIM(isbn)                                   AS isbn,
        TRIM(title)                                  AS title,
        COALESCE(NULLIF(TRIM(author), ''), 'unknown') AS author,
        NULLIF(TRIM(release_year), '0')::INT         AS release_year,
        COALESCE(NULLIF(TRIM(publisher), ''), 'unknown') AS publisher,
        ROW_NUMBER() OVER (
            PARTITION BY TRIM(isbn) ORDER BY _loaded_at DESC
        ) AS rn
    FROM {{ source('bronze', 'books') }}
)
SELECT * FROM ranked WHERE rn = 1
```

Faktová tabuľka spája hodnotenia s dimenziami a počíta window metriky
uvedené v kapitole 2.

### Testy

`models/schema.yml` definuje 31 testov: `not_null`, `unique`,
`accepted_values` (rating 1–5, gender) a `relationships` z faktovej tabuľky
do `dim_date`, `dim_user` a `dim_book`.

Výsledok:

```
Completed successfully
Done. PASS=47 WARN=0 ERROR=0 SKIP=0 TOTAL=47
```

Kontrolné počty: `fact_rating` 10 000 riadkov, `dim_book` 271 378,
`dim_user` 278 858, `dim_date` 1 095 dní, priemerné hodnotenie 3,01.

---

## 4. Vizualizácie

SQL dotazy sú v `analyses/analytic_queries.sql`. Grafy sú vygenerované
skriptom `reporting/generate_graphs.py` z reporting vrstvy dbt; obrázky sú
v `analyses/graphs/`.

### 4.1 Top 10 kníh podľa priemerného hodnotenia

```sql
SELECT title, author, rating_count, avg_rating
FROM dbt_reporting.rpt_top_books
ORDER BY avg_rating DESC, rating_count DESC;
```

![Top knihy](analyses/graphs/01_top_books.png)

**Interpretácia:** Prvé priečky sú knihy s priemerom 5,00, ale len
2 hodnoteniami (napr. *The File On H.*, *Juniper*, *Name Of The Game #33*).
Ide o malú vzorku – rebríček slúži na ukážku metódy, nie na seriózne
odporúčanie. Pri knihách s väčším počtom hodnotení je priemer stabilnejší.

### 4.2 Hodnotenia podľa vekovej skupiny

```sql
SELECT age_group, rating_count, users_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_age_group
ORDER BY age_group;
```

![Hodnotenia podľa veku](analyses/graphs/02_ratings_by_age_group.png)

**Interpretácia:** Najviac hodnotení (4 222, teda 42,2 %) pochádza od
používateľov **65+**; nasledujú skupiny 55–64 (1 252) a 25–34 (1 216).
Priemerné hodnotenie je vo všetkých skupinách takmer rovnaké – pohybuje sa
od 2,97 do 3,05. Vek teda počet hodnotení ovplyvňuje, ale priemerné
hodnotenie nie.

### 4.3 Počet hodnotení v čase

```sql
SELECT rating_month::DATE, rating_count, users_count, avg_rating
FROM dbt_reporting.rpt_ratings_by_month
ORDER BY rating_month;
```

![Hodnotenia podľa mesiaca](analyses/graphs/03_ratings_by_month.png)

**Interpretácia:** Aktivita je počas celého obdobia 2020–2022 stabilná,
približne 236–330 hodnotení za mesiac (priemer ~278). Najviac je
august 2022 (330), najmenej február 2021 (236). Priemerné hodnotenie
zostáva medzi 2,83 a 3,15, takže nevidno sezónny ani dlhodobý trend.

### 4.4 Top vydavateľstvá podľa počtu hodnotení

```sql
SELECT publisher, rating_count, books_count, avg_rating
FROM dbt_reporting.rpt_top_publishers
ORDER BY rating_count DESC;
```

![Top vydavateľstvá](analyses/graphs/04_top_publishers.png)

**Interpretácia:** Dominuje **Harlequin** (272 hodnotení, 267 kníh,
priemer 3,07), nasledujú **Silhouette** (158) a **Ballantine Books** (148).
Rozdiel v priemernom hodnotení medzi vydavateľstvami je malý (2,81–3,16),
takže popularita vydavateľa nesúvisí jednoznačne s kvalitou hodnotenia.

### 4.5 Rozloženie hodnotenia 1–5

```sql
SELECT rating, rating_count, share_pct
FROM dbt_reporting.rpt_rating_distribution
ORDER BY rating;
```

![Rozloženie hodnotenia](analyses/graphs/05_rating_distribution.png)

**Interpretácia:** Hodnotenia sú rozložené takmer rovnomerne: každá známka
má približne 19,5–20,4 %. To je pre reálne recenzie netypické (zvyčajne
prevládajú 4 a 5) a naznačuje, že dataset je vyvážený alebo syntetický.
Pre analýzu to znamená, že priemerné hodnotenie kníh treba interpretovať
opatrne.

---

## 5. Štruktúra projektu a spustenie

```
amazonbooks_dbt/
├── dbt_project.yml
├── profiles.yml
├── README.md
├── ingestion/
│   ├── 1ab_ingestion.sql       # DDL + \COPY do bronze
│   ├── prepare_csv.py          # normalizácia kódovania na UTF-8
│   └── data/                   # 5 zdrojových CSV
├── models/
│   ├── sources.yml
│   ├── schema.yml              # testy dimenzií a faktovej tabuľky
│   ├── staging/                # 5 silver modelov
│   ├── marts/                  # 3 dimenzie + história + fact_rating
│   └── reporting/              # 5 reporting pohľadov
├── snapshots/
│   └── user_snapshot.sql       # SCD Type 2
├── analyses/
│   ├── analytic_queries.sql
│   └── graphs/                 # 5 PNG + query_results.json
├── reporting/
│   └── generate_graphs.py
└── docs/
    ├── source_erd.png          # ERD zo zadania
    ├── star_schema.png         # ERD výslednej schémy
    └── generate_diagrams.py
```

### Spustenie od nuly

```bash
# 1) PostgreSQL
docker run -d --name amazonbooks-pg \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=amazonbooks_project \
  -p 5432:5432 postgres:16

# 2) Normalizácia kódovania (voliteľné, ak CSV obsahujú cp1252)
python ingestion/prepare_csv.py

# 3) Import do bronze
psql -h localhost -U postgres -d amazonbooks_project \
  -f ingestion/1ab_ingestion.sql

# 4) dbt build
DBT_PROFILES_DIR=. dbt build

# 5) Vizualizácie
python reporting/generate_graphs.py
```

---

## 6. Záver

Pipeline pokrýva celý tok Extract → Load → Transform: 5 CSV → bronze →
staging → Star Schema → reporting. Model má jednu faktovú tabuľku
(10 000 hodnotení), 3 dimenzie a SCD Type 2 pre používateľov. Testy
(47/47 PASS) overujú kľúče, referenčnú integritu a prípustné hodnoty.
Päť vizualizácií ukazuje prácu s reporting vrstvou a interpretáciu metrík.

---

**Autor:** Egor Ilichev
**Predmet:** Databázové technológie (FPVaI/KI/DT/22), 2026/2027
**Dátum:** december 2026
