# BaselScript: справочник. B. Файлы и данные

Метки: **[запуск]** проверено на MED_REMINDER / TEST_PDF / SCRIPTS_PDF (Windows, 2026-11-13/14), **[док]** есть в FOR_AI/semantics/06_files_data.md и примерах, **[код]** выбор ветки прочитан в Program.cs, параметры запуском не проверены.

Команда выбирается по имени и по словам в параметрах (не только по имени). Поэтому ошибка в имени параметра может отправить команду в другую ветку или вовсе никуда: неизвестная ветка пропускается молча.

## Описание файла и чтение
| Команда | Синтаксис | Что делает | Статус |
|---|---|---|---|
| file | `file id=NAME record=(#a,#b,#c) dir=DIR` (также `name=`, коротко `rec=`/`r=`) | описывает структуру записи: порядок переменных = порядок полей в файле (разделитель `;`). Должно стоять в сцене, до `read` | [запуск] |
| read | `read file=NAME [dir=DIR]` | читает файл, ставит `#_count_of_records` и массивы `#<поле>_array[#i]` | [запуск] |
| read | `read file=NAME act=SECTION` | вызывает SECTION как ФИЛЬТР по каждой записи (`#_select_record=1` оставляет запись). Не подходит для работы с каждой записью: у нас отработал только для первой | [запуск] |
| read | `read file=NAME array=...` | чтение в массив | [код] |
| read | `read script=...` | чтение текста скрипта в строку | [код] |
| get | `get record=#i file=NAME` | берёт запись i в переменные. В нашем тесте переменные НЕ обновились, поэтому используем массивы `_array` | [запуск] (не работает как ждали) |
| get | `get selected ...` | режим «редактирование выбранной» | [код] |
| select_record | `select_record ...` | выбор записи | [код] |

Типовой цикл по записям (проверено): `read` → `#n=#_count_of_records` → `#idx=0` → `while #idx < #n sec=ИМЯ`, а внутри секции `#x=#поле_array[#idx]` и в конце `#idx=#idx+1`. Счётчики нужно инициализировать до `#n=#n+1`, иначе «operand is not digit!».

## Запись и изменение
| Команда | Синтаксис | Статус |
|---|---|---|
| write_record | `write_record file=NAME dir=DIR record=(...)` (порядок значений = порядок в `file ... record=`) | [док] |
| update_record / update_current | меняет текущую запись | [код] |
| update_records / update_all_records / update_file | меняет файл целиком | [код] |
| delete_rec | `delete_rec file=NAME ...`: в секции задать `#_delete_record = 1` для удаляемой записи | [код] |
| delete | `delete record=selected|all|N file=NAME directory=DIR` (ветка: в параметрах есть `record` и `fil`) | [код] |
| delete | `delete file=NAME directory=DIR` (ветка: есть `file`) | [код] |
| delete | `delete subdir=...` (ветка: есть `subdir`) | [код] |

## Работа с файлами
| Команда | Синтаксис | Статус |
|---|---|---|
| copy | `copy file=... ` (ветка: есть `file`); `copy ... hash_array` другая ветка | [код] |
| rename | `rename file=...` | [код] |
| replace | `replace file=...` | [код] |
| backup_create / backup_restore / save_as / share | см. актуальные синтаксисы в `actions.def` | [код] |
| create_pdf | `create_pdf file=NAME dir=DIR title="TEXT" text=#var [size=11]`: PDF A4, Helvetica, умляуты и €, перенос строк и страниц. Результат `#_pdf_ok`, `#_pdf_pages`, `#_pdf_file`, `#_error`. Кириллица пока «?» | [запуск] Windows |
| show_pdf | `show_pdf file=NAME dir=DIR`: открывает PDF в программе просмотра. Результат `#_show_pdf_result` (1/0), `#_show_pdf_error` | [запуск] Windows; Android [код] |

## Ловушки
1. Любое действие, имя которого **начинается с `fil`**, попадает в обработчик `file` (ветка `StartsWith("fil")`). Не называйте свои команды/действия так.
2. `get record=` не обновляет переменные в нашем тесте, а `read ... act=` работает как фильтр, а не как цикл. Для обработки каждой записи используйте массивы `_array`.
3. `file ... record=(...)` вне сцены или после `read` не работает.
4. Незаполненные поля в CSV ломают чтение списка (индекс вне диапазона на Windows): заполняйте пустые значения при выгрузке.
5. Параметры в одну строку или с `\` в конце строки для переноса.
