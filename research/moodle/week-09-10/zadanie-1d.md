# Seminár 10 – Zadanie 1d (ELT Northwind pomocou dbt)

**Zdroj:** https://edu.ukf.sk/mod/assign/view.php?id=294966 (FPVaI/KI/DT/22-2027, Týždeň 9 a 10)
**Dátum kontroly:** 29.11.2026. Otvorené: 25.11.2026 12:30, termín: 7.12.2026 23:59.

> 📘 Príklad 1d – ELT Northwind pomocou DBT
>
> V tejto úlohe vytvorte ELT pipeline pre databázu Northwind, ktorá obsahuje údaje
> o objednávkach, zákazníkoch, produktoch, dodávateľoch a zamestnancoch. Vychádzajte
> z navrhnutej schémy snehovej vločky zo zadania Seminár 7 Zadanie 1d.
>
> CSV súbory k databáze Northwind sa nachádzajú v kurze v časti Dataset. Pri spracovaní
> vychádzajte z predchádzajúceho zadania, pričom v tomto zadaní proces zopakujete nad
> dátami Northwind. Vytvorte databázu `northwind_dbt`, a celý proces realizujte pomocou DBT.
> DBT projekt musí obsahovať nasledovnú štruktúru:
>
> ```
> northwind_dbt/
> ├── dbt_project.yml      # hlavný konfiguračný súbor
> ├── models/              # SQL modely pre silver a gold vrstvu a reportovanie
> │   ├── sources.yml      # konfiguračný súbor pre informáciu o zdrojových údajoch
> │   ├── staging/
> │   ├── marts/
> │   └── reporting/
> └── ingestion/           # SQL importy na naplnenie zdrojových dát z CSV súborov
>     └── data/            # zdrojové CSV súbory
> ```
>
> Navrhnite minimálne 3 vizualizácie vo forme reportingu, ktoré prezentujú kľúčové metriky
> alebo odpovedajú na dôležité otázky. Pri každom grafe:
> - uveďte SQL dotaz, ktorý spustíte v pgAdmin cez Query Builder,
> - vložte obrázok grafu,
> - interpretujte, čo vizualizácia ukazuje.
>
> 💡 Premýšľajte: Pri reportingu sa zamyslite, aké informácie by ste sa chceli dozvedieť
> o objednávkach a akým typom grafu by ich bolo možné vizualizovať.

## Čo odovzdať

- zip súbor celého DBT projektu `northwind_dbt.zip`, ktorý bude obsahovať všetky
  požadované vrstvy a zdrojové súbory,
- 3 grafy reprezentujúce vizualizácie z reportingov a k nim SQL príkazy
  s interpretáciami grafov.

⚠️ Vypracované súbory uložiť do vetvy `week-10` v Git repozitári, commit a push.
