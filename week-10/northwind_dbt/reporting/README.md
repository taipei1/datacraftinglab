# Reporting – Northwind (Seminár 10, Zadanie 1d)

Vizualizácie vznikli z dbt modelov vrstvy `reporting` (`dbt_reporting.*`).
Grafy boli vygenerované z reálnych výsledkov dotazov spustených v pgAdmin Query Builder
(ekvivalentný skript: `generate_graphs.py`). Faktová tabuľka obsahuje 518 položiek
objednávok v celkovej hodnote **386 424,23 USD**.

## 1. Tržby podľa mesiaca objednávky (Line Chart)

**SQL dotaz (Query Builder):**

```sql
SELECT order_month::DATE, order_count, items_sold, revenue
FROM dbt_reporting.rpt_revenue_by_month
ORDER BY order_month;
```

![Tržby podľa mesiaca](graphs/01_revenue_by_month.png)

**Interpretácia:** Tržby od júla 1996 do januára 1997 rastú – z 37 779,85 USD na
83 400,47 USD, t. j. najvyšší mesiac je január 1997 s 33 objednávkami a 2 401
predanými kusmi. Február 1997 je v grafe výrazne nižší (19 978,91 USD), ale ide
len o čiastočný mesiac – dataset končí 12. 2. 1997, preto tento pokles nie je
reálnym prepadom predaja.

## 2. Top 10 produktov podľa tržby (Bar Chart)

**SQL dotaz (Query Builder):**

```sql
SELECT product_name, category_name, units_sold, revenue
FROM dbt_reporting.rpt_top_products
ORDER BY revenue DESC;
```

![Top 10 produktov](graphs/02_top_products.png)

**Interpretácia:** Najväčší podiel na tržbách má **Côte de Blaye** (62 976,50 USD
z 239 predaných jednotiek), čo je viac ako trikrát viac než druhý produkt
Thüringer Rostbratwurst (20 796,72 USD). Dôvodom je vysoká jednotková cena
v kategórii Beverages – produkty s nižšou cenou, ako Raclette Courdavault
(346 kusov), síce predávajú viac kusov, ale generujú menšiu tržbu.

## 3. Tržby podľa krajiny zákazníka (Bar Chart)

**SQL dotaz (Query Builder):**

```sql
SELECT country, order_count, revenue
FROM dbt_reporting.rpt_revenue_by_country
ORDER BY revenue DESC
LIMIT 10;
```

![Tržby podľa krajiny](graphs/03_revenue_by_country.png)

**Interpretácia:** Najväčším trhom je **USA** (69 611,75 USD z 29 objednávok),
nasleduje Rakúsko (51 671,96 USD z len 13 objednávok) a Nemecko (47 241,82 USD).
Rakúsko má výrazne vyššiu priemernú hodnotu objednávky než USA – 13 objednávok
vytvorilo takmer 75 % tržieb USA, čo naznačuje nákup drahších produktov
(napr. Côte de Blaye).

## Ako spustiť

```bash
# z koreňa repozitára, po vytvorení DB northwind_dbt
cd week-10/northwind_dbt
psql -h localhost -U postgres -d northwind_dbt -f ingestion/1nw_ingestion.sql
DBT_PROFILES_DIR=. ../../.venv/bin/dbt build
PGPASSWORD=postgres ../../.venv/bin/python reporting/generate_graphs.py
```
