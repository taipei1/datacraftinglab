# northwind_dbt — ELT Northwind pomocou dbt (Seminár 10, Zadanie 1d)

Štruktúra projektu:

```
northwind_dbt/
├── dbt_project.yml        # materializácie: staging=view, marts=table, reporting=view
├── profiles.yml           # pripojenie na PostgreSQL (DBT_PROFILES_DIR=.)
├── ingestion/
│   ├── 1nw_ingestion.sql  # \COPY zdrojových CSV do schémy bronze
│   └── data/              # 8 CSV súborov z Datasetu kurzo (Northwind)
└── models/
    ├── sources.yml        # deklarácie 8 zdrojových tabuliek bronze
    ├── staging/           # 8 modelov: TRIM + pretypovanie, source()
    ├── marts/             # 5 dimenzií + fact_order_line (hviezda), ref()
    └── reporting/         # 3 analytické pohľady + grafy a interpretácie
```

Spustenie:

```bash
createdb northwind_dbt
cd week-10/northwind_dbt
psql -h localhost -U postgres -d northwind_dbt -f ingestion/1nw_ingestion.sql
DBT_PROFILES_DIR=. ../../.venv/bin/dbt build
PGPASSWORD=postgres ../../.venv/bin/python reporting/generate_graphs.py
```

Výsledok overenia: `dbt build` — 17/17 modelov OK (6 tabuliek, 11 pohľadov),
faktová tabuľka 518 riadkov, tržba 386 424,23 USD. Reporting a grafy pozri
v `reporting/README.md`.
