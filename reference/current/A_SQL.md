# BaselScript: справочник. A. SQL

Метки: [запуск] проверено на MED_REMINDER, [код] прочитано в исходниках.

## SQL
Перед любой `SQL_*` (кроме `SQL_SECURITY_*`) нужен `db_use "ИМЯ"`, иначе `#_error` = «Keine Anwendungsdatenbank ausgewählt» и команда пропускается [код]. Перед выполнением проверяются права скрипта (`CheckSqlAccess`) в системной базе [код].

Порядок разбора команд (важен для префиксов): SQL_DROP, SQL_CREATE, SQL_ENSURE_COLUMN, SQL_LIST_COLUMNS, SQL_ENSURE, SQL_INSERT, SQL_UPDATE, SQL_DELETE, SQL_SELECT_SUM, SQL_SELECT_COUNT, SQL_SELECT_AVG, SQL_SELECT / SQL_EXIST [код].

| Команда | Синтаксис | Результат | Статус |
|---|---|---|---|
| SQL_CREATE_TABLE | `SQL_CREATE_TABLE table(t) fields(a:TYPE,b:TYPE)` | таблица создана; столбцы NOT NULL | [запуск] |
| SQL_DROP_TABLE | `SQL_DROP_TABLE table(t)` (DROP TABLE IF EXISTS) | | [код] |
| SQL_ENSURE_COLUMN | `SQL_ENSURE_COLUMN table(t) field(f:TYPE)` добавляет столбец, если его нет | `#_ensure_column_result`=1/0, `#_ensure_column_added`=1/0, `#_error` | [запуск] |
| SQL_LIST_COLUMNS | `SQL_LIST_COLUMNS table(t) OUTPUT(#var)` | имена столбцов в `#var`, `#_list_columns_result` | [код] |
| SQL_ENSURE | `SQL_ENSURE INTO t(f1,f2) KEY(f1) VALUES(v1,v2)`: вставка, только если записи с таким ключом нет (это НЕ «добавить столбец») | | [код] |
| SQL_INSERT | `SQL_INSERT INTO t(f1,f2) VALUES(#a,'text')`. Одна строка; в VALUES только `#var`, `'текст'`, число, NULL; функции и выражения нельзя. | `#_last_id` = id вставленной строки | [запуск] |
| SQL_UPDATE | `SQL_UPDATE table(t) FIELDS(a=#x,b=#y) WHERE(id=#id)` или классическая форма `UPDATE t SET a=#x WHERE id=#id`. Параметры режутся по пробелам: условие `WHERE(...)` писать без пробелов | | [запуск] простое `WHERE(id=#x)`; сложное [код] |
| SQL_DELETE | `SQL_DELETE table(t) WHERE(id=#id)` или `SQL_DELETE FROM t WHERE id=#id` | | [запуск] |
| SQL_SELECT_COUNT | `SQL_SELECT_COUNT TABLE(t) [WHERE(...)] OUTPUT(#n)` (OUTPUT обязателен) | число в `#n` | [код] |
| SQL_SELECT_SUM | `SQL_SELECT_SUM поле FROM t [WHERE(...)] OUTPUT(#x)` | сумма; NULL даёт 0 | [код] |
| SQL_SELECT_AVG | `SQL_SELECT_AVG поле FROM t [WHERE(...)] OUTPUT(#x)` | | [код] |
| SQL_SELECT | `SQL_SELECT поля FROM t [WHERE ..] [ORDER BY ..] [OUTPUT(...)]` | см. ниже | [запуск] |
| SQL_EXIST | `SQL_EXIST t OUTPUT(#x)` (проверка существования таблицы) | 1/0 | [код] |

### SQL_SELECT в CSV-файл (проверено)
`SQL_SELECT CASE WHEN lead1 IS NULL THEN 60 ELSE lead1 END, id, drug FROM med_dose ORDER BY dose_time OUTPUT(#_directory_files,MEDS.csv)` пишет файл `MEDS.csv` с разделителем `;`. Правила из практики:
- Не использовать запятые внутри CASE/функций (команда режет по запятым): `CASE WHEN col IS NULL THEN 60 ELSE col END` работает.
- Пустые значения давали пустые поля и ломали чтение списка; заменять через CASE на значение по умолчанию.
- Файл читается командой `read file=NAME.csv dir=#_directory_files`, дальше `#_count_of_records` и массивы `#<поле>_array[#i]`.

### Ловушки
1. `SQL_CREATE_TABLE`: все столбцы NOT NULL, поэтому INSERT должен задавать значения всех.
2. `WHERE(...)` с пробелами внутри режется по пробелам. Условие в одну «клетку».
3. Новые столбцы в старой базе добавляются `SQL_ENSURE_COLUMN`; старые строки получают NULL, а `WHERE(col IS NULL)` в UPDATE не заработал, обходить через `CASE` в SELECT.
4. `SQL_ENSURE` и `SQL_ENSURE_COLUMN` легко перепутать: разные команды.
5. Команды SQL_SECURITY_* (ключ доступа, защищённые скрипты) работают с системной базой и не требуют `db_use`.

