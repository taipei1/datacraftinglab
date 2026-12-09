# Datacraftinglab — Databázové technológie (FPVaI/KI/DT/22)

**Статус:** active  
**Профиль:** study  
**Категория:** study  
**Начато:** 2026-09-30  
**Охват:** недели 1–10, семинары 3–10  
**Последняя проверка:** 2026-12-09  
**Следующий шаг:** дождаться оценок в Moodle за Seminár 9 (1a, 1b) и Seminár 10 (1c, 1d); семестровый проект — открыт 01.12.2026, сдача до 10.01.2027.

Репозиторий со всеми тестами, заданиями и решениями за семестр. Ветка `main` —
полный набор; ветки `week-*` — снимки на момент сдачи.

## Как читать репозиторий

- Каждое задание — отдельная папка `seminarN_zadanie_X/`.
- `zadania.md` — полный текст задания/теста и введённые ответы.
- `README.md` внутри папки — что это, где решение, как проверить, какой commit.
- Если решения нет в папке, README укажет файл в корне: так требуют задания
  недель 4, 5 и 8 (общая структура ветки, относительные пути в notebook-ах).
- Все commit'ы запушены в `github.com/taipei1/datacraftinglab`; `main` —
  ветка по умолчанию.

## Карта заданий

| # | Задание | Тема | Условие | Решение | Commit | Статус |
|---|---|---|---|---|---|---|
| 1 | Неделя 1 | SQL: таблицы, JOIN, агрегации, подзапросы | `01_create_tables.sql` … `04_subqueries.sql` | те же файлы + `docs/week-01-subqueries-14-rieseni.md` | `ddbc3be`, `c97e346` | готово |
| 2 | Семинар 3 — 1a | VIEW, индексы, процедуры | [`zadania.md`](seminar3_zadanie_1a/zadania.md) | ответы и SQL внутри `zadania.md` | `3b2d47d` | тест выполнен 11.10.2026 |
| 3 | Семинар 3 — 1b | CTE, window functions, `WITH RECURSIVE` | [`zadania.md`](seminar3_zadanie_1b/zadania.md) | ответы и SQL внутри `zadania.md` | `3b2d47d` | тест выполнен 11.10.2026 |
| 4 | Семинар 4 — 1c | Window functions, retail | [`zadania.md`](seminar4_zadanie_1c/zadania.md) | [`01_window_functions_retail.sql`](01_window_functions_retail.sql) + `online_retail.csv` | `ace2a3c` | тест выполнен 18.10.2026 |
| 5 | Семинар 4 — 1d | Window functions, superstore | [`zadania.md`](seminar4_zadanie_1d/zadania.md) | [`02_window_functions.sql`](02_window_functions.sql); таблицы superstore из предыдущих занятий | `ace2a3c` | тест выполнен 18.10.2026 |
| 6 | Семинар 5 — 1a | Файлы: CSV, XLSX, Parquet | [`zadania.md`](seminar5_zadanie_1a/zadania.md) | [`file_handling.ipynb`](file_handling.ipynb) + входы/выходы в корне | `60edbd1`, `8df2c51`, `6ec84f7` | готово |
| 7 | Семинар 5 — 1b | Валидация данных и ошибки | [`zadania.md`](seminar5_zadanie_1b/zadania.md) | [`error_handling.ipynb`](error_handling.ipynb) + `sales_data_*`, `validation_report.csv` | `60edbd1`, `8df2c51`, `6ec84f7` | готово |
| 8 | Семинар 6 — 1a | MovieLens, звезда | [`README`](seminar6_zadanie_1a/README.md) | `movielens_ddl.sql`, `movielens_erd.png`, zip | `9f67966` | сдано 01.11.2026 |
| 9 | Семинар 6 — 1b | Chinook, звезда | [`README`](seminar6_zadanie_1b/README.md) | `chinook_ddl.sql`, `chinook_erd.png`, zip | `9f67966` | сдано 01.11.2026 |
| 10 | Семинар 6 — 1c | Northwind, звезда | [`README`](seminar6_zadanie_1c/README.md) | `northwind_ddl.sql`, `northwind_erd.png`, zip | `9f67966` | сдано 01.11.2026 |
| 11 | Семинар 7 — 1d | Northwind, снежинка | [`README`](seminar7_zadanie_1d/README.md) | `northwind_snowflake_ddl.sql`, ERD, zip | `798eb39` | готово |
| 12 | Семинар 7 — 1e | Pagila, снежинка | [`README`](seminar7_zadanie_1e/README.md) | `pagila_snowflake_ddl.sql`, ERD, zip | `798eb39` | готово |
| 13 | Семинар 8 — MovieLens | Batch / streaming | [`README`](week-08/README.md) | [`batch_streaming.ipynb`](batch_streaming.ipynb) + `ratings.csv` | `c9084ac` | сдано 15.11.2026 |
| 14 | Семинар 8 — Northwind | Batch / streaming, orders | [`README`](week-08/README.md) | [`batch_streaming_orders.ipynb`](batch_streaming_orders.ipynb) + `orders.csv` | `c9084ac` | сдано 15.11.2026 |
| 15 | Семинар 9 — 1a | ELT MovieLens, bronze/silver/gold | [`README`](week-09/README.md) | `week-09/1_ingestion.sql`, `2_staging.sql`, `3_transform.sql` | `aabaa85` | сдано 29.11.2026 |
| 16 | Семинар 9 — 1b | ELT Northwind | [`README`](week-09/README.md) | `week-09/1nw_ingestion.sql`, `2nw_staging.sql`, `3nw_transform.sql` | `aabaa85` | сдано 29.11.2026 |
| 17 | Семинар 10 — 1c | dbt MovieLens | [`README`](week-10/README.md) | [`week-10/movielens_dbt/`](week-10/movielens_dbt/) | `787dce8` | сдано 29.11.2026 |
| 18 | Семинар 10 — 1d | dbt Northwind + 3 графика | [`README`](week-10/README.md) | [`week-10/northwind_dbt/`](week-10/northwind_dbt/), `week-10/northwind_dbt.zip`, HTML-отчёт | `787dce8`, `2618d1b` | сдано 29.11.2026 |

Ссылки на commit'ы: `https://github.com/taipei1/datacraftinglab/commit/<hash>`.

## Структура

```
.
├── README.md                      # этот файл — карта заданий
├── AGENTS.md                      # правила работы агента в репозитории
├── docs/                          # разборы и решения недели 1
│
├── 01_create_tables.sql           # неделя 1 — SQL-основы
├── 02_joins.sql
├── 03_aggregations.sql
├── 04_subqueries.sql
├── northwind_data.sql
├── customers.csv, orders.csv, products.csv, FlourMills_Sales_2022_2024.csv
│
├── seminar3_zadanie_1a/           # тест: VIEW, индексы, процедуры
├── seminar3_zadanie_1b/           # тест: CTE, window functions, recursive
├── seminar4_zadanie_1c/           # retail + 01_window_functions_retail.sql
├── seminar4_zadanie_1d/           # superstore + 02_window_functions.sql
├── seminar5_zadanie_1a/           # file_handling.ipynb
├── seminar5_zadanie_1b/           # error_handling.ipynb
├── seminar6_zadanie_1a/           # MovieLens, звезда
├── seminar6_zadanie_1b/           # Chinook, звезда
├── seminar6_zadanie_1c/           # Northwind, звезда
├── seminar7_zadanie_1d/           # Northwind, снежинка
├── seminar7_zadanie_1e/           # Pagila, снежинка
│
├── week-06/                       # исходные датасеты MovieLens/Chinook/Northwind
├── week-08/                       # README семинара 8 (notebook-ы в корне)
├── week-09/                       # ELT-скрипты + data/movielens, data/northwind
├── week-10/                       # два dbt-проекта + zip + HTML-отчёт
├── research/moodle/               # условия заданий и датасеты из Moodle
└── dialogs/                       # итоги сессий
```

Файлы семинаров 4, 5 и 8 лежат в корне намеренно: задания требовали
определённую структуру ветки, а notebook-ы используют относительные пути
(`ratings.csv`, `sales_report.xlsx` и т.п.).

## Ветки

| Ветка | Что содержит |
|---|---|
| `main` | полный семестр; **ветка по умолчанию** |
| `week-01` | снимок после недели 1 |
| `week-04` | снимок после window functions |
| `week-05` | снимок после notebook-ов |
| `week-06` | снимок после семинаров 3, 6, 7 |
| `week-08` | снимок после batch/streaming |
| `week-09` | снимок после ELT |
| `week-10` | снимок после dbt (последний перед `main`) |

Ветки названы по моменту сдачи, а не по номеру семинара: например, материалы
семинара 3 попали в `week-06`. Старые ветки не удаляются — это история сдачи.

## Как проверять

- SQL-скрипты выполнялись на PostgreSQL 16 (docker, `postgres:16`).
- Notebook-ы выполнялись через `jupyter nbconvert --execute`; выводы с числами
  сохранены в `.ipynb`.
- dbt: `DBT_PROFILES_DIR=. ../../.venv/bin/dbt build`; результаты —
  `movielens_dbt` 16/16, `northwind_dbt` 17/17 моделей, 0 ошибок.
- Точные команды и ожидаемые числа — в `README.md` каждой задачи.

## Источники и данные

- `research/moodle/week-09-10/` — условия и датасеты семинаров 9–10.
- `week-06/`, `week-09/data/` — исходные CSV для ELT и dbt.
- `ratings.csv` (1 000 209 строк), `online_retail.csv` (92 822 строки) — данные
  для семинаров 4 и 8.
- Сырые HTML/JSON-дампы Moodle (`data/moodle/`, `raw_html/`) не входят в
  `main`: они дублируют `zadania.md` и содержат персональные данные/сессионный
  ключ. В старых ветках `raw_html/` ещё остаётся как история.

## Семестровый проект

Открыт 01.12.2026, сдача до 10.01.2027. В этом репозитории пока нет отдельной
папки проекта; когда начнётся — добавить `semester-project/` и строку в карту
заданий.
