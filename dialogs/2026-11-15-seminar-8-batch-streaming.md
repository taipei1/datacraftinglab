# Семинар 8 — batch, micro-batch и streaming

## Задача

Сдать два notebook-а по теме «Batch a streaming spracovanie dát»: `batch_streaming.ipynb`
(MovieLens) и `batch_streaming_orders.ipynb` (Northwind orders). Ветка `week-08`,
commit + push, потом загрузка файлов в Moodle.

## Что сделано

- Задание найдено в Moodle (курс 9259, неделя 8): два `assign` — 293847 и 294345,
  дедлайн 15.11.2026 23:59.
- Скачаны стартовые notebook-и и датасеты: `ratings.csv` (1 000 209 строк),
  `orders.csv` (196 строк).
- `batch_streaming.ipynb`: заменён путь к CSV на относительный, notebook выполнен
  целиком на локальном PostgreSQL 16 (docker). Результаты: исторический batch
  904 471, новых 95 738, средний рейтинг выборки 3,626.
- `batch_streaming_orders.ipynb`: написаны решения задач 1–8 (загрузка CSV, деление
  по 1.1.1997, raw ingestion в `northwind.orders`, batch-метрики, выборка 44 заказов,
  micro-batch/streaming, два блока графиков, таблица первого результата).
  Историческая часть: 152 заказа, 66 клиентов, доля перевозчика 3 — 38,16 %;
  на выборке — 22,73 % во всех трёх подходах.
- Ветка `week-08` создана от `week-06`, README дополнен разделом week-08,
  commit `c9084ac`, push в `github.com/taipei1/datacraftinglab`.
- Оба notebook-а загружены в Moodle (`Odoslané na hodnotenie`), скачанные обратно
  файлы совпадают по md5 с локальными.

## Решения

- MovieLens `ratings.csv` взят из `week-06/MovieLens/` — это тот же файл из папки
  курса; повторная загрузка 47 МБ обрывалась по таймауту.
- Notebook-и лежат в корне ветки, как в требуемой структуре из задания.
- Окружение — `.venv` в репозитории (в `.gitignore`), чтобы `sys.executable`
  в выводе выглядел нормально.

## Где файлы

- `batch_streaming.ipynb`, `batch_streaming_orders.ipynb`, `ratings.csv`, `orders.csv`
- `README.md` — раздел «Vetva week-08»
- ветка `week-08`, commit `c9084ac`

## Проверка

- Оба notebook-а выполнены без ошибок (`nbconvert --execute`), выводы содержат
  реальные числа прогона.
- `git log origin/week-08` — коммит на GitHub.
- Moodle: `Odoslané na hodnotenie` у обоих заданий, файлы скачаны и сверены.

## Следующий шаг

Проверить оценку в Moodle после закрытия задания; при замечаниях — править
notebook и перезаливать.
