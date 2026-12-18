# BaselScript: справочник. C. Папки и пути

Метки: **[запуск]** проверено запуском (Windows, 2026-11-13/14), **[код]** прочитано в Program.cs / Actions.cs / Config.cs.

## Как задаются пути
- `dir=` принимает: имя переменной-папки (`#_directory_files`), путь с `APPDIR` (`APPDIR/files`), обычный путь. `APPDIR` заменяется на корневую папку приложения (Windows: `C:\baselscript`, поэтому `C:/baselscript/files/...`). Двойные `//` сводятся к одному. [код: Config.MakeDirectoryPath, MakeFilePath]
- Пустой `dir=` даёт ошибку «directory is bad». [код]
- Разделитель в путях скрипта всегда `/`.

### Готовые папки (значения Windows, `APPDIR` = `C:\baselscript`)
| Переменная | Папка |
|---|---|
| `#_directory_main` | APPDIR |
| `#_directory_files` | APPDIR/files (сюда пишут `create_pdf`, `SQL_SELECT ... OUTPUT`) [запуск] |
| `#_directory_temp` | APPDIR/files/temp |
| `#_directory_sqlite` | APPDIR/sqlite |
| `#_directory_system` | APPDIR/system |
| `#_directory_schemes` / `_parameters` / `_fields` | APPDIR/system/schemes, /parameters, /fields |
| `#_directory_files_examples` / `_files_kml` | APPDIR/files/examples, /kml |
| `#_directory_images`, `_images_icons`, `_images_examples`, `_images_flags` | APPDIR/files/images, /icons, /examples, /flags |
| `#_directory_sound`, `_sound_examples` | APPDIR/files/sound, /examples |
| `#_directory_music`, `_music_examples` | APPDIR/files/music, /examples |
| `#_directory_script` | APPDIR/script (здесь лежат скрипты) |
| `#_directory_script_system` / `_template` / `_examples` | APPDIR/script/system, /template, /examples |
| `#_directory_download` | папка загрузок пользователя |
Все значения из Config.cs [код]. На Android `APPDIR` другой (папка приложения), список переменных тот же.

## Команды
### directory_list (сокращения: `directory_l...`, `dir_l...`)
`directory_list dir=DIR target_file=NAME [target_dir=DIR2] [mode=X] [filter=*.script]` [запуск]
- Записывает таблицу в файл `NAME` (по умолчанию `temp` в `#_directory_temp`). Если файл уже есть, он удаляется и создаётся заново. [код]
- Имена параметров можно сокращать: `target_f`/`to_f` (файл), `target_d`/`to_d` (папка файла), `dir`, `mod`, `filter`. [код]
- Строка таблицы (разделитель `;`, в конце тоже `;`): **имя ; расширение (с точкой) ; размер ; дата время**. Для папок: `имя ; пробел ; <dir> ; дата`. [код]
- Размер **не в байтах**: если больше 1024, то в килобайтах с `k` (например `13.1k`), иначе число байт. [код]
- `mode=` пусто: в список попадают и папки, и первая строка `...` (подъём вверх). Любое другое значение `mode=`: только файлы, без `...`. [код]
- `filter=` стандартная маска Windows (`*.script`, `*.*`). [код]
- Чтение: объявить `file id=NAME record=(#f_name,#f_ext,#f_len,#f_date) dir=...`, затем `read file=NAME`. Список из такой таблицы в `LIST` показывают с `tile=file name=NAME`. [запуск + док]
- Пример, который работает у нас: `directory_list dir=APPDIR/script target_file=scripts` даёт 398 строк-скриптов. [запуск]

### search_dir
`search_dir file=NAME` ищет файл по имени рекурсивно в папке установки и кладёт папку первого найденного в `#_SELECTED_DIRECTORY` (со слешем `/`). Если ничего нет, переменная пустая. [код]

### create subdirectory
`create subdirectory=NAME directory=DIR` создаёт подпапку; результат в `#_error`. [код]

### delete subdir
`delete subdir=...` удаляет папку. [код: ветка по слову `subdir`]

### driver_list
Список дисков Windows (`driver_list`). [код, параметры не проверены]

## Ловушки
1. **Размер в `directory_list` строка, а не число**: `13.1k`. Для сравнений и сумм она не годится.
2. Расширение приходит **с точкой** (`.script`), сравнивать с `".script"`.
3. Без `mode=` в таблице есть папки и строка `...`. Для списка только файлов задавайте `mode=files` и/или `filter`.
4. Таблица **пересоздаётся** при каждом вызове: старый файл удаляется.
5. Порядок строк тот, в котором отдаёт операционная система. Сортировать нужно отдельно.
