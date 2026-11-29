# Seminár 9 – Zadanie 1b (ELT Northwind, manuálne)

**Zdroj:** https://edu.ukf.sk/mod/assign/view.php?id=294731 (FPVaI/KI/DT/22-2027, Týždeň 9 a 10)
**Dátum kontroly:** 29.11.2026. Otvorené: 18.11.2026 12:30, termín neuvedený.

> 📘 Príklad 1b – ELT Northwind
>
> V tejto úlohe vytvorte manuálnu ELT pipeline pre databázu Northwind, ktorá obsahuje
> údaje o objednávkach, zákazníkoch, produktoch, dodávateľoch a zamestnancoch.
> Vychádzajte z navrhnutej schémy snehovej vločky zo zadania Seminár 7 Zadanie 1d.
>
> CSV súbory k databáze Northwind sa nachádzajú v kurze v časti Dataset. Pri spracovaní
> vychádzajte z predchádzajúceho zadania, pričom v tomto zadaní proces zopakujete nad
> inými dátami. Vytvorte databázu `northwind_elt`, v ktorej pre každú vrstvu vytvorte
> vždy samostatnú schemu (bronze, silver, gold), v ktorej realizujte jednotlivé príkazy.
>
> 💡 Premýšľajte: Najskôr preskúmajte obsah CSV súborov, aby ste mohli stanoviť
> jednoznačné dátové typy už v bronze vrstve. Následne potom v silver vrstve už nie je
> opätovné pretypovanie nutné.

## Čo odovzdať

- SQL skript (Bronze) na načítanie zdrojových CSV do databázy a nastavenie správnych
  dátových typov, ktoré budú importované do DB pomocou `COPY` — `1nw_ingestion.sql`.
- SQL skript (Silver) na vytvorenie pohľadov na tabuľky z bronze vrstvy — `2nw_staging.sql`.
- SQL skript (Gold) na vytvorenie tabuliek dimenzií a faktovej tabuľky reprezentujúcich
  hviezdicovú schému pre Northwind (vychádzajte z riešenia Seminár 7 Zadanie 1d) a príkazy
  na naplnenie z pohľadov silver vrstvy — `3nw_transform.sql`.

⚠️ Vypracované súbory uložiť do vetvy `week-09` v Git repozitári, commit a push.
