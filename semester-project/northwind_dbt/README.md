# Northwind – semestrálny projekt: ELT v PostgreSQL pomocou dbt

**Predmet:** Databázové technológie (FPVaI/KI/DT/22), 2026/2027
**Autor:** Egor Ilichev, 7. skupina (streda 16:30)
**GitHub repozitár:** <https://github.com/taipei1/datacraftinglab>
**Projekt:** `semester-project/northwind_dbt/`

Projekt implementuje kompletný ELT proces nad reálnym datasetom **Northwind**
(ukážková databáza obchodu, ktorá je súčasťou zadania). Dáta sú načítané do
PostgreSQL do bronze vrstvy, transformované nástrojom **dbt** do staging
(silver) a dimenzionálneho modelu (gold) a nakoniec sprístupnené v reporting
vrstve pre vizualizácie.

---

## 1. Úvod a popis zdrojových dát

### 1.1 Téma a výber datasetu

Northwind je klasický dataset maloobchodného obchodu s potravinami. Obsahuje
zákazníkov, zamestnancov, dodávateľov, produkty, objednávky a ich položky.
Vybral som ho preto, že:

- ide o reálne (hoci anonymizované) transakčné dáta s jasnou doménou,
- má prirodzený **order-to-cash** biznis proces – od objednávky zákazníka až
  po jej expedíciu,
- veľkosť je dostatočná na zmysluplné agregácie (196 objednávok,
  518 položiek, 91 zákazníkov, 77 produktov), ale projekt zostáva
  reprodukovateľný na bežnom notebooku,
- obsahuje prirodzené hierarchie (kategória → produkt → dodávateľ), vďaka
  ktorým je vidieť rozdiel medzi zdrojovým a dimenzionálnym modelom.

### 1.2 Biznis proces a účel analýzy

Biznis procesom je **predaj a expedícia objednávok**. Každá objednávka patrí
jednému zákazníkovi, vybavuje ju jeden zamestnanec a expeduje ju jeden
dopravca. Objednávka sa skladá z jednej alebo viacerých položiek; každá
položka odkazuje na produkt a nesie množstvo.

Analýza je zameraná na:

- vývoj tržieb v čase (mesačné trendy),
- výkonnosť produktov a kategórií,
- príspevok zákazníkov a krajín k tržbám,
- výkonnosť zamestnancov a dopravcov.

### 1.3 Typy údajov a zdrojové tabuľky

Zdrojom je 8 CSV súborov s oddeľovačom `;`. Všetky stĺpce sa pri importe
načítajú ako `TEXT` a typy sa nastavujú až v staging vrstve. Každá tabuľka
má technické metadáta `_source_file` a `_loaded_at`.

| Tabuľka | Riadkov | Význam v doméne |
|---|---:|---|
| `categories` | 8 | Kategórie produktov (Beverages, Dairy Products, …). |
| `suppliers` | 29 | Dodávatelia produktov s kontaktom, adresou a krajinou. |
| `products` | 77 | Produkty s cenou, jednotkou, dodávateľom a kategóriou. |
| `customers` | 91 | Zákazníci – firmy s kontaktnou osobou, adresou a krajinou. |
| `employees` | 10 | Zamestnanci, ktorí vybavujú objednávky. |
| `shippers` | 3 | Dopravcovia zabezpečujúci expedíciu. |
| `orders` | 196 | Hlavičky objednávok: zákazník, zamestnanec, dátum, dopravca. |
| `orderdetails` | 518 | Položky objednávok: produkt a objednané množstvo. |

### 1.4 ERD pôvodnej dátovej štruktúry

![ERD zdrojových dát](docs/ERD_source.png)

Vzťahy v zdrojových dátach:

- `products.supplierid` → `suppliers.supplierid`,
- `products.categoryid` → `categories.categoryid`,
- `orders.customerid` → `customers.customerid`,
- `orders.employeeid` → `employees.employeeid`,
- `orders.shipperid` → `shippers.shipperid`,
- `orderdetails.orderid` → `orders.orderid`,
- `orderdetails.productid` → `products.productid`.

---

## 2. Návrh dimenzionálneho modelu

### 2.1 Hviezdicová schéma

Navrhol som **Star Schema** s jednou faktovou tabuľkou na úrovni položky
objednávky a piatimi dimenziami. Produktová dimenzia je zámerne
denormalizovaná – obsahuje názov kategórie aj dodávateľa, takže reportovacie
dotazy nepotrebujú ďalšie spájanie. Zdrojová snehová hierarchia
(`products → categories/suppliers`) je tak zbalená do hviezdy.

![Dimenzionálny model](docs/dimensional_model.png)

**Bus matrix**

| Biznis proces | dim_date | dim_customer | dim_product | dim_employee | dim_shipper |
|---|:---:|:---:|:---:|:---:|:---:|
| Predaj objednávok | ✓ | ✓ | ✓ | ✓ | ✓ |

### 2.2 Faktová tabuľka `fact_order_line`

- **Zrno (grain):** jeden riadok = jedna položka objednávky.
- **Primárny kľúč:** `order_detail_id`.
- **Cudzie kľúče:** `date_id`, `customer_id`, `product_id`, `employee_id`,
  `shipper_id`.
- **Degenerovaná dimenzia:** `order_id` (číslo objednávky bez samostatnej
  dimenzie).
- **Metriky:** `quantity`, `unit_price`, `line_amount` (množstvo × cena).
- **Odvodené metriky pomocou window functions:**
  - `line_number` – poradie položky v rámci objednávky (`ROW_NUMBER`),
  - `order_total` – celková suma objednávky (`SUM() OVER`),
  - `line_share_pct` – podiel položky na objednávke (`SUM() OVER`),
  - `customer_line_rank` – poradie najdrahších položiek zákazníka
    (`DENSE_RANK`).

```sql
ROW_NUMBER() OVER (
    PARTITION BY order_id ORDER BY order_detail_id
) AS line_number,

SUM(line_amount) OVER (
    PARTITION BY order_id
) AS order_total,

ROUND(
    line_amount / NULLIF(SUM(line_amount) OVER (PARTITION BY order_id), 0) * 100,
    2
) AS line_share_pct,

DENSE_RANK() OVER (
    PARTITION BY customer_id ORDER BY line_amount DESC
) AS customer_line_rank
```

### 2.3 Dimenzie a typy SCD

| Dimenzia | SCD typ | Obsah a zdôvodnenie |
|---|---|---|
| `dim_date` | **Typ 0** | Kalendárna dimenzia generovaná cez `GENERATE_SERIES` pre celé obdobie objednávok. Dátumy sa nemenia, preto Typ 0. |
| `dim_customer` | **Typ 2** | Aktuálny stav zákazníka (`valid_to IS NULL`). Zmeny mena, kontaktu, adresy, mesta, PSČ alebo krajiny vytvoria novú verziu. Plná história je v `dim_customer_history`. |
| `dim_product` | **Typ 1** | Produkt sa pri zmene prepíše. Obsahuje `category_name` a `supplier_name` denormalizované zo zdrojovej hierarchie. |
| `dim_employee` | **Typ 1** | Meno, priezvisko, celé meno a dátum narodenia. Historické zmeny nie sú pre analýzu potrebné. |
| `dim_shipper` | **Typ 1** | Dopravca a telefón; atribúty sa aktualizujú na mieste. |

SCD Type 2 je implementovaný dbt snapshotom:

```sql
{% snapshot customer_snapshot %}
{{ config(
    target_schema='snapshots',
    unique_key='customer_id',
    strategy='check',
    check_cols=['customer_name', 'contact_name', 'address',
                'city', 'postal_code', 'country']
) }}
SELECT * FROM {{ ref('stg_customers') }}
{% endsnapshot %}
```

Snapshot aktuálne obsahuje 91 zákazníkov (91 aktuálnych verzií), pretože
zdrojový dataset je statický. Mechanizmus je však pripravený na ďalšie
načítania – pri zmene atribútu vznikne nová verzia a pribudne história.

---

## 3. ELT proces pomocou dbt

Projekt je rozdelený na vrstvy **bronze → silver (staging) → gold (marts)
→ reporting**. Každá vrstva má vlastnú schému, takže je jasné, odkiaľ dáta
pochádzajú.

### 3.1 Extract – načítanie CSV do bronze vrstvy

Dataset je súčasťou projektu v priečinku `ingestion/data/`. Import zabezpečuje
skript `ingestion/1nw_ingestion.sql`, ktorý vytvorí schému `bronze`, tabuľky
s textovými stĺpcami a naplní ich príkazom `\COPY`.

```sql
CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.orders (
    orderid     TEXT,
    customerid  TEXT,
    employeeid  TEXT,
    orderdate   TEXT,
    shipperid   TEXT,
    _source_file TEXT DEFAULT 'orders.csv',
    _loaded_at  TIMESTAMPTZ DEFAULT now()
);

\COPY bronze.orders (orderid, customerid, employeeid, orderdate, shipperid)
FROM 'ingestion/data/orders.csv'
WITH (FORMAT csv, DELIMITER ';', HEADER true);
```

Rovnaký vzor sa použije pre všetkých 8 tabuliek. Výsledok importu:

| Tabuľka | Riadkov |
|---|---:|
| `bronze.categories` | 8 |
| `bronze.suppliers` | 29 |
| `bronze.products` | 77 |
| `bronze.customers` | 91 |
| `bronze.employees` | 10 |
| `bronze.shippers` | 3 |
| `bronze.orders` | 196 |
| `bronze.orderdetails` | 518 |

### 3.2 Load – naplnenie modelov

Po importe sa celý projekt zostaví jedným príkazom:

```bash
DBT_PROFILES_DIR=. dbt build
```

Materializácie sú nastavené v `dbt_project.yml`:

| Vrstva | Schéma | Materializácia | Účel |
|---|---|---|---|
| staging | `dbt_staging` | `view` | Čistenie a pretypovanie zdroja. |
| marts | `dbt_marts` | `table` | Dimenzie a faktová tabuľka. |
| reporting | `dbt_reporting` | `view` | Agregované reporting pohľady. |
| snapshots | `snapshots` | `table` | SCD Type 2 história zákazníkov. |

### 3.3 Transform – čistenie, casty a dimenzie

**Staging modely** robia `TRIM`, pretypovanie a zjednotenie názvov stĺpcov.
Príklad:

```sql
SELECT
    TRIM(orderid)::INT          AS order_id,
    TRIM(customerid)::INT       AS customer_id,
    TRIM(employeeid)::INT       AS employee_id,
    TRIM(orderdate)::TIMESTAMP  AS order_date,
    TRIM(shipperid)::INT        AS shipper_id
FROM {{ source('bronze', 'orders') }}
```

**Dimenzia dátumu** sa generuje pre celý rozsah objednávok:

```sql
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT   AS date_id,
    d::DATE                       AS full_date,
    EXTRACT(DAY FROM d)::INT      AS day,
    EXTRACT(MONTH FROM d)::INT    AS month,
    EXTRACT(QUARTER FROM d)::INT  AS quarter,
    EXTRACT(YEAR FROM d)::INT     AS year,
    TRIM(TO_CHAR(d, 'Day'))       AS day_name,
    TRIM(TO_CHAR(d, 'Month'))     AS month_name,
    EXTRACT(ISODOW FROM d)::INT IN (6, 7) AS is_weekend
FROM GENERATE_SERIES(
    (SELECT MIN(order_date)::DATE FROM {{ ref('stg_orders') }}),
    (SELECT MAX(order_date)::DATE FROM {{ ref('stg_orders') }}),
    INTERVAL '1 day'
) AS gs(d)
```

**Faktová tabuľka** spája objednávky, položky a produktové ceny a pridáva
window functions uvedené v kapitole 2.2:

```sql
WITH base AS (
    SELECT
        od.order_detail_id,
        od.order_id,
        TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id,
        o.customer_id,
        od.product_id,
        o.employee_id,
        o.shipper_id,
        od.quantity,
        p.unit_price,
        (od.quantity * p.unit_price)::NUMERIC(12,2) AS line_amount
    FROM {{ ref('stg_orderdetails') }} od
    JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
    JOIN {{ ref('dim_product') }} p ON p.product_id = od.product_id
)
SELECT
    *,
    ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY order_detail_id)
        AS line_number,
    SUM(line_amount) OVER (PARTITION BY order_id) AS order_total,
    ROUND(line_amount / NULLIF(SUM(line_amount) OVER (PARTITION BY order_id), 0) * 100, 2)
        AS line_share_pct,
    DENSE_RANK() OVER (PARTITION BY customer_id ORDER BY line_amount DESC)
        AS customer_line_rank
FROM base
```

### 3.4 Validácia a testy

`models/schema.yml` definuje 59 testov:

- `not_null` a `unique` na kľúčoch dimenzií a faktovej tabuľky,
- `relationships` z faktovej tabuľky do všetkých piatich dimenzií,
- `accepted_values` pre `is_weekend`.

Výsledok `dbt build`:

```
Completed successfully
Done. PASS=59 WARN=0 ERROR=0 SKIP=0 TOTAL=59
```

Kontrolné počty po zostavení:

- `dbt_marts.fact_order_line` – 518 riadkov,
- celková tržba – **386 424,23 USD**,
- priemerná hodnota položky – **745,99 USD**,
- `dbt_marts.dim_customer` – 91 aktuálnych zákazníkov,
- `snapshots.customer_snapshot` – 91 verzií.

---

## 4. Vizualizácie dát

Vizualizácie vychádzajú z reporting vrstvy `dbt_reporting`. SQL dotazy sú
v `analyses/analytic_queries.sql` a dajú sa spustiť v pgAdmin Query Tool.
Grafy boli vygenerované reprodukovateľným skriptom
`reporting/generate_graphs.py` (matplotlib) z rovnakých dotazov; obrázky sú
v `analyses/graphs/`.

### 4.1 Vývoj tržieb podľa mesiaca

```sql
SELECT order_month::DATE, order_count, items_sold, revenue
FROM dbt_reporting.rpt_revenue_by_month
ORDER BY order_month;
```

![Tržby podľa mesiaca](analyses/graphs/01_revenue_by_month.png)

**Interpretácia:** Tržby rástli z 37 779,85 USD (júl 1996) na maximum
83 400,47 USD (január 1997). December 1996 a január 1997 sú najsilnejšie
mesiace (63 721,23 a 83 400,47 USD). Pokles vo februári 1997 na
19 978,91 USD nie je reálny prepad – dataset sa končí 11 objednávkami
v tomto mesiaci, ide teda o neúplné obdobie.

### 4.2 Top 10 produktov podľa tržby

```sql
SELECT product_name, category_name, units_sold, revenue
FROM dbt_reporting.rpt_top_products
ORDER BY revenue DESC;
```

![Top produkty](analyses/graphs/02_top_products.png)

**Interpretácia:** Dominuje **Côte de Blaye** s tržbou 62 976,50 USD, čo je
16,3 % celkových tržieb, hoci sa predalo len 239 kusov – ide o drahý produkt.
Nasledujú Thüringer Rostbratwurst (20 796,72 USD) a Raclette Courdavault
(19 030,00 USD). Rebríček mieša drahé produkty s malým objemom a lacnejšie
produkty s vysokým počtom kusov (napr. Camembert Pierrot, 430 kusov).

### 4.3 Tržby podľa krajiny zákazníka

```sql
SELECT country, order_count, revenue
FROM dbt_reporting.rpt_revenue_by_country
ORDER BY revenue DESC
LIMIT 10;
```

![Tržby podľa krajiny](analyses/graphs/03_revenue_by_country.png)

**Interpretácia:** Najväčší trh sú **USA** (69 611,75 USD z 29 objednávok),
nasleduje Rakúsko (51 671,96 USD) a Nemecko (47 241,82 USD). Rakúsko má
však len 13 objednávok – priemerná objednávka je tam výrazne vyššia než
v USA. To ukazuje, že samotný počet objednávok nevysvetľuje tržby; dôležitá
je ich hodnota.

### 4.4 Top 10 zákazníkov podľa tržby

```sql
SELECT customer_name, country, order_count, items_sold, revenue
FROM dbt_reporting.rpt_top_customers
ORDER BY revenue DESC;
```

![Top zákazníci](analyses/graphs/04_top_customers.png)

**Interpretácia:** Najhodnotnejší zákazník je **Ernst Handel** (Rakúsko)
s 35 631,21 USD z 10 objednávok. Mère Paillarde (Kanada) dosiahla
23 362,60 USD len z 5 objednávok, čo naznačuje veľmi vysokú priemernú
hodnotu objednávky. Top 10 zákazníkov tvorí podstatnú časť celkových
tržieb, preto má zmysel venovať im retenčnú pozornosť.

### 4.5 Tržby podľa kategórie produktov

```sql
SELECT category_name, order_count, items_sold, revenue
FROM dbt_reporting.rpt_revenue_by_category
ORDER BY revenue DESC;
```

![Tržby podľa kategórie](analyses/graphs/05_revenue_by_category.png)

**Interpretácia:** Najsilnejšia kategória sú **Beverages** (99 464,50 USD,
25,7 % tržieb), nasledujú Dairy Products (69 921,00 USD) a Confections
(54 909,16 USD). Najslabšie sú Produce (23 401,40 USD) a Grains/Cereals
(22 327,75 USD). Sortiment sa teda sústreďuje na nápoje a mliečne výrobky.

### 4.6 Tržby podľa zamestnanca (doplnkové)

```sql
SELECT full_name, order_count, revenue
FROM dbt_reporting.rpt_employee_sales
ORDER BY revenue DESC;
```

![Tržby podľa zamestnanca](analyses/graphs/06_employee_sales.png)

**Interpretácia:** **Margaret Peacock** vygenerovala 105 696,50 USD
(27,4 % tržieb) zo 40 objednávok – viac než dvojnásobok druhej Nancy Davolio
(57 690,39 USD). Rozdiel je čiastočne daný počtom objednávok, ale aj ich
hodnotou; údaj je vhodný na porovnanie výkonnosti, nie na hodnotenie
kvality práce.

---

## 5. Štruktúra projektu a spustenie

```
northwind_dbt/
├── dbt_project.yml
├── profiles.yml
├── README.md
├── ingestion/
│   ├── 1nw_ingestion.sql          # DDL + \COPY do bronze
│   └── data/                      # 8 zdrojových CSV
├── models/
│   ├── sources.yml                # deklarácia bronze tabuliek
│   ├── schema.yml                 # testy dimenzií a faktovej tabuľky
│   ├── staging/                   # 8 silver modelov
│   ├── marts/                     # 5 dimenzií + história + fact_order_line
│   └── reporting/                 # 6 reporting pohľadov
├── snapshots/
│   └── customer_snapshot.sql      # SCD Type 2
├── analyses/
│   ├── analytic_queries.sql       # SQL pre vizualizácie
│   └── graphs/                    # 6 PNG grafov + query_results.json
├── reporting/
│   └── generate_graphs.py         # generovanie grafov
└── docs/
    ├── ERD_source.png             # ERD zdrojových dát
    ├── dimensional_model.png      # Star Schema
    └── generate_diagrams.py       # generovanie diagramov
```

### Spustenie od nuly

```bash
# 1) PostgreSQL (alebo existujúca lokálna inštancia)
docker run -d --name northwind-pg \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=northwind_project \
  -p 5432:5432 postgres:16

# 2) Import CSV do bronze
psql -h localhost -U postgres -d northwind_project \
  -f ingestion/1nw_ingestion.sql

# 3) dbt build (staging + marts + reporting + snapshot + testy)
DBT_PROFILES_DIR=. dbt build

# 4) Grafy
python reporting/generate_graphs.py
```

Pripojenie je v `profiles.yml`; heslo sa dá prepísať premennou
`DBT_PASSWORD` (predvolene `postgres`).

---

## 6. Záver

Projekt demonštruje kompletný ELT tok: surové CSV → bronze → staging →
hviezdicový model → reporting. Dôraz je na:

- správne zrno faktovej tabuľky a referenčnú integritu (testy
  `relationships`),
- SCD Type 2 pre zákazníkov a SCD Type 1 pre ostatné dimenzie,
- povinné window functions vo faktovej tabuľke,
- reprodukovateľné vizualizácie nad reporting vrstvou.

Výsledný model má 518 riadkov faktovej tabuľky, 5 dimenzií (plus
`dim_customer_history` pre SCD2), 6 reporting pohľadov a 59 úspešných
dbt testov. Všetky čísla v interpretáciách sú
vypočítané z dát projektu.

---

**Autor:** Egor Ilichev
**Predmet:** Databázové technológie (FPVaI/KI/DT/22), 2026/2027
**Dátum:** december 2026
