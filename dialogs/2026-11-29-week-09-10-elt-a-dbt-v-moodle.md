# Week 09–10: ELT a dbt v Moodle

**Дата:** 2026-11-29

## Задача

Сделать все доступные задания курса Databázové technológie (FPVaI/KI/DT/22-2027,
Moodle 9259): Seminár 9 — 1a (MovieLens ELT, тест) и 1b (Northwind ELT);
Seminár 10 — 1c (dbt MovieLens, тест) и 1d (dbt Northwind + 3 графика).

## Что сделано

- Прочитаны задания и вопросы тестов прямо в Moodle; сроки: у 1a/1b срока нет,
  у 1c/1d — 07.12.2026 23:59. Условия сохранены в `research/moodle/week-09-10/`.
- Написаны и реально выполнены на локальном PostgreSQL 16 (docker) все шесть SQL
  скриптов: MovieLens (bronze/silver/gold; 1 000 209 оценок) и Northwind
  (518 позиций факта, tržba 386 424,23 USD).
- Собраны dbt-проекты `movielens_dbt` (16 моделей) и `northwind_dbt` (17 моделей);
  `dbt build` прошёл без ошибок в обоих. Сделаны 3 графика с SQL и интерпретацией
  (tržby podľa mesiaca, top produkty, krajiny) + отдельный HTML-отчёт.
- Ветки `week-09` (commit `aabaa85`) и `week-10` (commits `787dce8`, `2618d1b`)
  запушены в `github.com/taipei1/datacraftinglab`.
- Все четыре задания сданы в Moodle: тесты 1a (`attempt=574889`) и 1c
  (`attempt=574891`) укончены, assign 1b и 1d — «Odoslané na hodnotenie».
  Файлы, скачанные обратно из Moodle, совпали по md5 с локальными.

## Источники

- Moodle: `https://edu.ukf.sk/mod/quiz/view.php?id=294729` (1a),
  `.../mod/assign/view.php?id=294731` (1b),
  `.../mod/quiz/view.php?id=294965` (1c),
  `.../mod/assign/view.php?id=294966` (1d), Dataset — `.../mod/folder/view.php?id=294468`
  (проверено 29.11.2026).
- Локальные копии условий — `research/moodle/week-09-10/zadanie-1b.md`, `zadanie-1d.md`.

## Где файлы

- `week-09/` — 6 SQL-скриптов, CSV и README; `week-10/movielens_dbt/`,
  `week-10/northwind_dbt/` — dbt-проекты, `northwind_dbt.zip`, HTML-отчёт.
- `research/moodle/week-09-10/` — датасеты и условия заданий.
- `dialogs/2026-11-29-week-09-10-elt-a-dbt-v-moodle.md` — этот итог.

## Проверка

- `dbt build`: 16/16 и 17/17 моделей PASS, 0 ERROR (postgres:16, dbt 1.13).
- Moodle: оба теста «Ukončené dňa 29.11.2026»; оба assign «Odoslané na hodnotenie»,
  1d отдан за 8 дней до срока; md5 всех 5 загруженных файлов совпали.

## Следующий шаг

Дождаться оценок в Moodle; при замечаниях поправить скрипты/модели, перезалить
и закоммитить. Семестровый проект открывается 01.12.2026, сдача до 10.01.2027.
