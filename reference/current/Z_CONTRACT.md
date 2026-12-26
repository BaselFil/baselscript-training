# Z. Полный контракт языка (создан автоматически из actions.def и functions.def, 2026-12-17)

Этот файл **полон по построению**: в нём каждое действие и каждая функция, которые знает интерпретатор.
Используйте его, чтобы ответить на вопрос «есть ли в языке X». Если X здесь есть, он существует.

Колонка «Описание»:
- **пример**: есть рабочие примеры и параметры в BASELSCRIPT_REFERENCE.md, смотрите их;
- **текст**: описано в одном из файлов A-M, найдите по имени;
- **только контракт**: имя и (если есть) синтаксис известны, примера нет. Использовать можно только в записанной здесь форме, параметры не додумывать; если синтаксиса нет, скажите пользователю, что форма не подтверждена.

## Проверено по коду Android (2026-12-18)

Просмотрены обработчики команд обеих версий (Android: Actions.cs, scene1.cs; Windows: Program.cs, 2026-12-18). Метки в колонке «Описание»: **Android, по коду**, **только Windows, по коду**, **не генерировать**. Команды `vibrate` (на Windows без действия) и `mail` (на обеих) работают. `get_location`, `start_compass`, `get_compass`, `stop_location`, `stop_compass` на Windows не ошибаются: они ставят `#_location_result=0` / `#_compass_result=0` с текстом ошибки и вызывают `sec=`; скрипты для GPS всё равно начинайте с проверки `$get_os()`. Ещё: в Windows-коде есть команда `create_service file=.. [hash_array=1..5]` (создаёт `_SERVICE_for_<file>.script`), но её нет в actions.def; не генерируйте её без просьбы пользователя.

## Действия (команды)

| Имя | Совпадение | Синтаксис | Описание |
|---|---|---|---|
| array | Exact | не задан | пример |
| add | Exact | не задан | текст |
| change | Exact | не задан | текст |
| clear | Exact | не задан | пример |
| close | Exact | не задан | **только Windows, по коду**: закрывает дополнительное окно. На Android нет |
| const | Exact | не задан | пример |
| copy | Exact | не задан | пример |
| compass | Exact | compass [mode=start\|get\|stop] [sec=<section>] [interval=<ms>] | текст |
| console_run | Exact | console_run line=#input to=#answer [history=#lines]  (Windows only) | пример |
| copy_array | Exact | не задан | пример |
| create | Exact | не задан | пример |
| db_backup | Exact | не задан | пример |
| debug | Exact | debug #var1 #var2 #array[] #array[#i] "text" | пример |
| db_restore | Exact | не задан | пример |
| delay | Exact | не задан | текст |
| delete | Exact | не задан | пример |
| download | Exact | не задан | пример |
| draw | Exact | draw tile=type id=name from=x,y to=x,y c=color sw=width fill=0/1 - defaults via draw tile=property | пример |
| driver_list | Exact | не задан | текст |
| echo | Exact | не задан | текст |
| exit | Exact | не задан | текст |
| get | Exact | не задан | пример |
| get_compass | Exact | get_compass sec=<section>  (one measurement, Android) | текст |
| get_location | Exact | get_location [sec=<section>] [timeout=<seconds>] [follow=1]  (GPS, Android) | пример |
| insert_after | Exact | не задан | текст |
| insert_before | Exact | не задан | текст |
| insert_line_after | Exact | не задан | **Android, по коду**: синоним `insert_after` |
| insert_line_before | Exact | не задан | **Android, по коду**: синоним `insert_before` |
| join | Exact | не задан | текст |
| log | Exact | не задан | пример |
| merge | Exact | не задан | пример |
| merge_all_scripts | Exact | не задан | текст |
| message | Exact | не задан | пример |
| message_long | Exact | не задан | пример |
| message_short | Exact | не задан | текст |
| music | Exact | не задан | пример |
| parsing | Exact | не задан | текст |
| preformat | Exact | не задан | пример |
| print | Exact | не задан | пример |
| read | Exact | не задан | пример |
| redraw | Exact | не задан | текст |
| reduce_gups | Exact | не задан | **Android, по коду**: `reduce_gups input_file=.. [input_directory=..] [output_file=..] [output_directory=..]`. Сжимает повторные пробелы в текстовом файле |
| reload | Exact | не задан | пример |
| remove | Exact | remove array=#name index=n \| remove from_hash_array ... | пример |
| rename | Exact | не задан | текст |
| replace | Exact | не задан | текст |
| reverse | Exact | reverse array=#name | пример |
| sort | Exact | sort array=#name [order=asc\|desc] | пример |
| start_compass | Exact | start_compass sec=<section> [interval=<ms>]  (Android) | пример |
| stop_compass | Exact | stop_compass | пример |
| stop_location | Exact | stop_location | пример |
| device_has | Exact | device_has <feature>\|all  (compass accelerometer gyroscope light pressure proximity steps humidity temperature gps camera flashlight vibrator nfc bluetooth wifi telephony fingerprint)  (Android, Windows: clipboard, network, battery, device) | пример |
| get_battery | Exact | get_battery  (#_battery_level, #_battery_charging)  (Android, Windows: clipboard, network, battery, device) | пример |
| get_network | Exact | get_network  (#_network_type, #_network_online)  (Android, Windows: clipboard, network, battery, device) | пример |
| get_device | Exact | get_device  (#_device_model, #_device_manufacturer, #_device_android, #_device_sdk, #_device_language)  (Android, Windows: clipboard, network, battery, device) | текст |
| keep_screen_on | Exact | keep_screen_on on\|off  (Android, Windows: clipboard, network, battery, device) | текст |
| brightness | Exact | brightness level=<0-100\|auto>  (Android, Windows: clipboard, network, battery, device) | пример |
| flashlight | Exact | flashlight on\|off\|toggle  (Android, Windows: clipboard, network, battery, device) | пример |
| clipboard | Exact | clipboard set text="..." \| clipboard get  (#_clipboard)  (Android, Windows: clipboard, network, battery, device) | пример |
| dial | Exact | dial number=<phone>  (opens the phone app, Android only) | пример |
| sms | Exact | sms number=<phone> text="..."  (opens the SMS app, Android only) | пример |
| start_sensor | Exact | start_sensor type=<accelerometer\|gyroscope\|tilt\|shake\|light\|pressure\|proximity\|humidity\|temperature\|steps> sec=<section> [interval=<ms>] [force=<g>]  (#_sensor_x #_sensor_y #_sensor_z #_sensor_value, Android) | пример |
| get_sensor | Exact | get_sensor type=<sensor> sec=<section>  (one measurement, Android) | пример |
| stop_sensor | Exact | stop_sensor [type=<sensor>]  (Android) | пример |
| calendar_add | Exact | calendar_add title="..." start="2026-12-03 09:30" [end=..\|duration=<min>] [place=".."] [note=".."] [allday=1]  (opens the phone calendar, Android) | пример |
| calendar_list | Exact | calendar_list [from=2026-12-01] [days=7] [limit=50] sec=<section>  (#_event_count, arrays #ev_title #ev_start #ev_end #ev_place #ev_line, Android) | пример |
| calendar_open | Exact | calendar_open [date="2026-12-03"]  (Android) | пример |
| pick_date | Exact | pick_date [date=..] sec=<section>  (#_pick_date #_pick_day #_pick_month #_pick_year, Android) | пример |
| pick_time | Exact | pick_time [time="09:30"] sec=<section>  (#_pick_time #_pick_hour #_pick_minute, Android) | пример |
| pick_file | Exact | pick_file [type=image\|pdf\|text\|audio\|video\|any] sec=<section> [onerror_section=<section>]  (#_pick_file #_pick_dir #_pick_path #_pick_size, Android) | пример |
| take_photo | Exact | take_photo [name=NAME] [dir=DIRECTORY] sec=<section> [onerror_section=<section>]  (#_photo_file #_photo_dir #_photo_path #_photo_size, Android) | пример |
| contacts_list | Exact | contacts_list [query=TEXT] [limit=50] sec=<section> [onerror_section=<section>]  (#_contact_count and arrays #ct_name #ct_phone #ct_line, Android) | пример |
| http_get | Exact | http_get url=URL [header="Name: value"] [timeout=20] [sec=<section>] [onerror_section=<section>]  (#_http_status #_http_body) | пример |
| http_post | Exact | http_post url=URL body="TEXT" [type=json\|form\|text] [header="Name: value"] [timeout=20] [sec=<section>] [onerror_section=<section>]  (#_http_status #_http_body) | текст |
| speak | Exact | speak text="..." [lang=de\|en\|ru\|fr\|it\|es\|pt\|ja\|zh\|ko] [sec=<section>]  \|  speak stop  (reads the text aloud, Android and Windows) | пример |
| unique | Exact | unique array=#name | пример |
| restore | Exact | не задан | **Android, по коду**: только форма `restore ... field`; для копий данных см. `backup_restore`, `db_restore` |
| rewrite | Exact | не задан | пример |
| rewrite_all_scripts | Exact | не задан | текст |
| run | Exact | не задан | пример |
| save | Exact | не задан | пример |
| search | Exact | не задан | пример |
| select | Exact | не задан | **только Windows, по коду**: диалог выбора файла (как `open`) |
| select_record | Exact | не задан | пример |
| set | Exact | не задан | пример |
| sound | Exact | не задан | пример |
| split | Exact | не задан | пример |
| start | Exact | не задан | пример |
| start_timer | Exact | start_timer number=<1-7,9> interval=<ms> sec=<section> | пример |
| stop_timer | Exact | stop_timer [number=<1-7,9>]  (without number: all script timers) | пример |
| stop | Exact | не задан | пример |
| trace | Exact | не задан | пример |
| trace_as_is | Exact | не задан | текст |
| trace_asis | Exact | не задан | пример |
| trace_full | Exact | не задан | текст |
| assert | Exact | <condition> [message=<text>] | текст |
| test_run | Exact | dir=<path> [manifest=<file>] [mode=<all\|runtime\|validator>] [verbose=<0\|1>] | текст |
| update_all_records | Exact | не задан | текст |
| update_file | Exact | не задан | пример |
| update_records | Exact | не задан | пример |
| upload | Exact | не задан | **только Windows, по коду**: только `upload script ..` / `upload specscript ..` (загрузка на сервер); не генерировать без просьбы пользователя |
| write_record | Exact | не задан | пример |
| return | Exact | не задан | текст |
| break | Exact | не задан | текст |
| continue | Exact | не задан | текст |
| foreach | Exact | <variable> in <array[]> sec=<section> | пример |
| while | Exact | <condition> sec=<section> | текст |
| for | Exact | не задан | пример |
| call | Exact | <type>=<name> | пример |
| db_use | Exact | <db> | пример |
| CRYPTO_ENCRYPT | Exact | value=<v> key=<k> [OUTPUT(<x>)] | пример |
| CRYPTO_DECRYPT | Exact | value=<v> key=<k> [OUTPUT(<x>)] | пример |
| CRYPTO_FILTER_CSV | Exact | не задан | пример |
| CRYPTO_REKEY_DATABASE | Exact | не задан | пример |
| CLIPBOARD_SET | Exact | не задан | пример |
| location | Exact | location [mode=get\|stop] [sec=<section>] [timeout=<seconds>] - Android GPS, Windows sets #_location_error | текст |
| fil | Prefix | не задан | текст |
| timer | Prefix | не задан | пример |
| thumb | Prefix | не задан | **Android, по коду**: `thumbnail input_file=.. input_directory=.. output_file=.. output_directory=.. w=.. h=..` (сокращения i_f i_d o_f o_d) |
| create_thumb | Prefix | не задан | **только Windows, по коду**: вместе с `thumb..` (на Android есть `thumbnail`) |
| notif | Prefix | не задан | только контракт |
| delete_rec | Prefix | не задан | текст |
| update_current | Prefix | не задан | пример |
| update_record | Prefix | не задан | пример |
| directory_l | Prefix | не задан | текст |
| dir_l | Prefix | не задан | текст |
| search_dir | Prefix | не задан | текст |
| SQL_SECURITY_ADD_PROTECTED_SCRIPT | Prefix | master=<s> script=<s> OUTPUT(<x>) | пример |
| SQL_SECURITY_SET_PROTECTED_SCRIPTS | Prefix | не задан | **Android, по коду**, примера нет |
| SQL_SECURITY_INIT_PROTECTED_SCRIPTS | Prefix | OUTPUT(<x>) | пример |
| SQL_SECURITY_IS_UNLOCKED | Prefix | не задан | **Android, по коду**, примера нет |
| SQL_SECURITY_NEEDS_ACCESS_KEY | Prefix | не задан | **Android, по коду**: результат в `#_access_required` (1/0); пример в MID |
| SQL_SECURITY_ACCESS_ENABLED | Prefix | не задан | **Android, по коду**, примера нет |
| SQL_SECURITY_VERIFY_ACCESS_KEY | Prefix | не задан | пример |
| SQL_SECURITY_SET_ACCESS_KEY | Prefix | не задан | пример |
| SQL_SECURITY_CHANGE_ACCESS_KEY | Prefix | не задан | пример |
| SQL_SECURITY_DISABLE_ACCESS_KEY | Prefix | не задан | пример |
| SQL_DROP | Prefix | SQL_DROP_TABLE table(<t>) | текст |
| SQL_CREATE_TABLE | Exact | SQL_CREATE_TABLE table(<t>) fields(<f:type,...>) | пример |
| SQL_ENSURE | Prefix | SQL_ENSURE_COLUMN table(<t>) field(<f:type>) | текст |
| SQL_LIST_COLUMNS | Prefix | SQL_LIST_COLUMNS table(<t>) OUTPUT(<x>) | текст |
| SQL_INSERT | Prefix | SQL_INSERT INTO <t>(<f>) VALUES(<v>) | пример |
| SQL_UPDATE | Prefix | SQL_UPDATE table(<t>) FIELDS(<a>) [WHERE(...)] | пример |
| SQL_DELETE | Prefix | SQL_DELETE FROM <t> [WHERE(...)] | пример |
| SQL_SELECT_SUM | Prefix | SQL_SELECT_SUM <f> FROM <t> [WHERE(...)] OUTPUT(<x>) | текст |
| SQL_SELECT_COUNT | Prefix | SQL_SELECT_COUNT TABLE(<t>) [WHERE(...)] OUTPUT(<x>) | пример |
| SQL_SELECT_AVG | Prefix | SQL_SELECT_AVG <f> FROM <t> [WHERE(...)] OUTPUT(<x>) | текст |
| SQL_SELECT | Prefix | SQL_SELECT <f> FROM <t> [WHERE(...)] [OUTPUT(<x>)] | пример |
| SQL_EXIST | Prefix | SQL_EXIST <t> OUTPUT(<x>) | пример |
| CHART_BEGIN | Prefix | не задан | пример |
| CHART_VALUES_FROM_FILE | Prefix | не задан | пример |
| CHART_VALUES_FROM_ARRAY | Prefix | не задан | пример |
| CHART_VALUES | Prefix | не задан | только контракт |
| CHART_FROM_FILE | Prefix | не задан | пример |
| CHART_BIND | Prefix | не задан | пример |
| CHART_ARRAY_VALUES | Prefix | не задан | текст |
| CHART_ARRAY_LABELS | Prefix | не задан | **Android, по коду**: синоним `CHART_LABELS_FROM_ARRAY` |
| CHART_LABELS_FROM_ARRAY | Prefix | не задан | пример |
| CHART_ARRAY_COLORS | Prefix | не задан | **Android, по коду**: синоним `CHART_COLORS_FROM_ARRAY` |
| CHART_COLORS_FROM_ARRAY | Prefix | не задан | текст |
| CHART_SET | Prefix | не задан | пример |
| CHART_LINE | Prefix | не задан | текст |
| CHART_DRAW | Prefix | не задан | пример |
| vibrate | Exact | не задан | **Android, по коду**: `vibrate 1000` (миллисекунды; неверное значение даёт 500). На Windows принимается, но ничего не делает |
| mail | Exact | не задан | **Android, по коду**: `mail to=.. subject=.. text=.. [from=..] [file=.. dir=..] [host=.. port=..]`. Работает на Android и на Windows. Отправляет через SMTP с учётной записью из настроек профиля (пароль в config). Не генерировать, если пользователь не просил письмо |
| open | Exact | не задан | **только Windows, по коду**: `open`/`select` открывает диалог выбора файла (результат `#_SELECTED_FILE`, `#_SELECTED_DIRECTORY`). На Android нет |
| db_path | Exact | не задан | **только Windows, по коду**: пишет полный путь текущей базы в `#_database_path` |
| db_exists | Exact | не задан | **только Windows, по коду**: `db_exists <alias>`, результат `#_database_exists` (1/0), проверяет зарегистрированный псевдоним |
| db_current | Exact | не задан | **только Windows, по коду**: пишет имя текущей базы в `#_database` |
| notification_schedule | Exact | notification_schedule id=ID at="yyyy-MM-dd HH:mm:ss" timezone=AREA title="TEXT" text="TEXT" mode=exact\|inexact repeat=daily\|weekly db=NAME sql="SELECT ..." skip_empty=1 | пример |
| notification_cancel | Exact | notification_cancel id=ID | пример |
| notification_refresh | Exact | notification_refresh | пример |
| notification_permission | Exact | notification_permission kind=notifications\|exact | пример |
| share | Exact | share text="TEXT" [title="TEXT"]  \|  share file=NAME dir=DIRECTORY [text="TEXT"] [title="TEXT"] | пример |
| backup_create | Exact | backup_create file=NAME\|auto | пример |
| backup_restore | Exact | backup_restore file=NAME dir=DIRECTORY | пример |
| save_as | Exact | save_as file=NAME dir=DIRECTORY [name=NAME] | пример |
| create_pdf | Exact | create_pdf file=NAME.pdf dir=DIRECTORY title="TEXT" text=#var [size=11] | пример |
| show_pdf | Exact | show_pdf file=NAME.pdf dir=DIRECTORY | пример |
| check_script | Exact | check_script file=<name> dir=<path>  (checks a script with the validator, does not run it: #_check_ok 1/0, #_check_count, #_check_warnings, #_check_text, #_check_risky, #_check_report) | пример |
| save_text | Exact | save_text file=<name> dir=<path> text=<text>  (writes a text file, file name without path) | пример |

`Prefix` означает: подходит любое имя, начинающееся с этого слова (например `notif` покрывает `notification_*`). Точные имена семейств смотрите в примерах.

## Функции (вызываются как `$имя(...)`)

Арность `*` означает «число параметров не проверяется», в этом случае смотрите пример.

| Имя | Синонимы | Параметров | Описание |
|---|---|---|---|
| exist_field | field.exist_field | * | текст |
| sql_message | sql_mes, get_sql_message | 3 | текст |
| get_unit | get_os, unit, os | * | текст |
| get_screen_width | screen_width, get_width_screen, width_screen | * | текст |
| get_screen_height | screen_height, get_height_screen, height_screen | * | текст |
| get_height_virtual | height_virtual, get_virtual_height, virtual_height | * | текст |
| get_width_virtual | width_virtual, get_virtual_width, virtual_width | * | текст |
| get_screen_resolution | screen_resolution, get_resolution, resolution | * | текст |
| message | get_message | 2..* | пример |
| message_lower | get_message_lower, message_to_lower, get_message_to_lower | * | текст |
| message_upper | get_message_upper, message_to_upper, get_message_to_upper | * | текст |
| get_languages |  | 2 | языки приложения в файл `code;name;missing;`, см. L_DICTIONARY.md |
| get_messages |  | 3 | тексты языка в файл `key;english;text;state;` |
| set_message |  | 3 | свой текст (language,key,text), "" удаляет |
| get_language_task |  | 2 | задание на перевод для ИИ в `#_language_task` |
| import_messages |  | 4 | принять перевод от ИИ, `#_import_status` |
| value | get_value | * | текст |
| get_default_value | default_value | 3 | текст |
| key_length | key | * | текст |
| math.hex_to_decimal | hex_to_decimal, math.convert_hex_to_decimal, convert_hex_to_decimal | * | текст |
| math.decimal_to_hex | decimal_to_hex, math.Convert_decimal_to_hex, convert_decimal_to_hex | * | текст |
| math.decimal_to_bin | decimal_to_bin, math.convert_decimal_to_bin, convert_decimal_to_bin | * | текст |
| math.bin_to_decimal | bin_to_decimal, math.convert_bin_to_decimal, convert_bin_to_decimal | * | текст |
| math.abs | abs | * | текст |
| math.abs_diff | abs_diff, math.abs_dif, abs_dif | 2 | текст |
| math.sin | sin | *..2 | текст |
| math.sinh | sinh | *..2 | текст |
| math.cos | cos | *..2 | текст |
| math.cosh | cosh | *..2 | текст |
| math.sec | sec | *..2 | пример |
| math.sech | sech | *..2 | текст |
| math.cosec | cosec | *..2 | текст |
| math.cosech | cosech | *..2 | текст |
| math.tan | tan | *..2 | текст |
| math.tanh | tanh | *..2 | текст |
| math.cotan | cotan | *..2 | текст |
| math.coth | coth | *..2 | текст |
| math.arcsin | arcsin | *..2 | текст |
| math.arccos | arccos | *..2 | текст |
| math.sqrt | sqrt | 1..2 | текст |
| math.cbrt | cbrt | *..2 | текст |
| math.log10 | log10 | *..2 | текст |
| math.log2 | log2 | *..2 | текст |
| math.log | log | *..2 | пример |
| to_radians | math.to_radians | 1|2 | текст |
| to_degrees | math.to_degrees | 1|2 | текст |
| pow | math.pow | 2 | текст |
| math.start_random | start_random | * | текст |
| math.random | random | 2|4 | текст |
| math.random_color | random_color | * | текст |
| math.random_fullcolor | random_fullcolor, math.fullcolor, fullcolor | * | текст |
| math.factorial | factorial | * | текст |
| math.round_down | round_down | 2 | текст |
| math.round_up | round_up | 2 | текст |
| math.round | round | *..2 | текст |
| math.truncate | truncate, math.trunkate, trunkate, math.trunc, trunc | * | текст |
| math.odd | odd | * | текст |
| math.is_divisible_by_n | is_divisible_by_n | 2 | текст |
| math.decimal | decimal, math.dec, dec | * | текст |
| math.min | min | 2 | текст |
| math.max | max | 2 | текст |
| math.clamp | clamp | 3 | только контракт |
| array.counter | array.get_counter, array.get_counter_array, array.length, array.get_length, array.get_length_array | * | текст |
| array.min | array.get_min | * | текст |
| array.max | array.get_max | * | текст |
| array.sum | array.get_sum | * | текст |
| array.count_of_string | array.count_of_substring, array.number_of_string, array.get_count_of_string, array.get_number_of_string | 2 | текст |
| array.count_of_value | array.get_count_of_value | 2 | текст |
| array.clear |  | 1 | пример |
| array.contains | array.contains_in_array | 2 | текст |
| array.get | array.get_element | 2 | пример |
| array.join | array.join_elements | 2..3 | текст |
| array.add | array.add_element | 2 | текст |
| array.arrays_are_equell | array.2_arrays_are_equell | 3 | текст |
| array.get_first_index | array.get_index, get_first_index, get_index | 2 | текст |
| hash_array.get_value | hash_array.value, hash.get_value, hash.value | 2 | текст |
| hash_array.length | hash.length, hash.get_length, hash_array.get_length | * | текст |
| string.insert_separator | insert_separator | * | текст |
| string.decrypt | string.decode, decrypt, decode | * | текст |
| string.encrypt | string.encode, encrypt, encode | * | текст |
| convert_to_color | color, string.convert_to_color | * | текст |
| string.emailvalid | emailvalid | * | текст |
| string.md5 | md5 | * | текст |
| string.reverse | reverse | * | пример |
| string.repeat | repeat | 2 | текст |
| split_to_string | string.split_to_string | 2 | текст |
| starts_with | start_with, string.starts_with, string.start_with | 2|3 | текст |
| ends_with | string.ends_with | 2|3 | текст |
| split_to_fields | string.split_to_fields | 2..* | текст |
| split_to_array | string.split_to_array | 2 | текст |
| split_with_separators | string.split_with_separators, split_using_separators, string.split_using_separators | 2 | текст |
| all_substrings_between | all_substr_between, string.all_substrings_between, string.all_substr_between, get_all_substrings_between, string.get_all_substrings_between | 3 | текст |
| string.enclose_in_double_quotes | enclose_in_double_quotes | * | текст |
| enclose_in_symbols | string.enclose_in_symbols | 3 | текст |
| remove_first_last_symbols | string.remove_first_last_symbols | 3 | текст |
| remove_double_quotes | string.remove_double_quotes | * | текст |
| remove_quotes | string.remove_quotes | * | текст |
| string.position | position, string.position_substring, position_substring, indexof | 2 | текст |
| position_n_substring | string.position_n_substring, position_n_substr, string.position_n_substr | 3 | текст |
| substr | substring, get_substr, get_substring, string.substr, string.get_substr, string.get_substring, string.substring | 2..3 | текст |
| lower | string.lower, to_lower, string.to_lower | *..3 | текст |
| upper | string.upper, to_upper, string.to_upper | *..3 | текст |
| substr_between | string.substr_between, string.get_substr_between, substring_between, string.substring_between, string.get_substring_between | 3 | текст |
| replace_between | string.replace_between, replace_substring_between, string.replace_substring_between | 4 | текст |
| count_of_substring | string.count_of_substring | 2 | текст |
| reduce_spaces | string.reduce_spaces | * | текст |
| prepaire |  | * | текст |
| remove_spaces | string.remove_spaces | * | текст |
| remove_symbol | remove_symbols, string.remove_symbol, string.remove_symbols | 2 | текст |
| int_to_char | string.int_to_char, convert_int_to_char, string.convert_int_to_char | * | текст |
| char_to_int | string.char_to_int, convert_char_to_int, string.convert_char_to_int | * | текст |
| unicode_to_string | string.unicode_to_string, convert_unicode_to_string, string.convert_unicode_to_string | * | текст |
| string.delete_extention | file.delete_extention, delete_extention | * | текст |
| add_extention | string.add_extention, file.add_extention | 2 | текст |
| string.get_extention | file.get_extention, get_extention | * | текст |
| string.replace | replace | 3|4 | текст |
| string.insert_after_substr | insert_after_substr | 3 | текст |
| string.insert_after_index | insert_after_index | 3 | текст |
| delete_last_symbol | string.delete_last_symbol | * | текст |
| string.upper_first | upper_first, first_to_upper | * | текст |
| string.length | length, string.get_length, get_length | * | текст |
| rgb_to_hex | string.rgb_to_hex, convert_rgb_to_hex, string.convert_rgb_to_hex | 3 | текст |
| string.rgb_random | rgb_random | * | текст |
| string.get_contrasting_color | rgb_contrast | 1 | текст |
| string.counter_of_symbol | counter_of_symbol | 2 | текст |
| compute | string.compute, compute_string, string.compute_string | * | текст |
| concate2 | concat2 | * | текст |
| string.concate | concate, concat, conc, con | * | текст |
| string.trim_start | trim_start | * | текст |
| string.trim_end | trim_end | * | текст |
| string.trim | trim | * | текст |
| add_leading_symbols | string.add_leading_symbols | 2|3 | текст |
| add_string | string.add_string, string.add | 2 | текст |
| string.trim_leading_symbols | trim_leading_symbols | 2 | текст |
| string.trim_trailing_symbols | trim_trailing_symbols | 2 | текст |
| cont | contains, string.contains | 2 | текст |
| contains_number | string.contains_number | * | текст |
| count_occurrrence | count_occurr, count_contains, string.count_occurr | 2 | текст |
| string.is_text | is_text | * | текст |
| string.is_number | is_number | * | текст |
| string.is_integer | is_integer | * | текст |
| string.is_numeric | is_numeric | * | текст |
| string.is_upper | is_upper | * | текст |
| string.is_lower | is_lower | * | текст |
| string.format | format | 2..3 | текст |
| string.money | money, format.money | 1..4 | текст |
| money.input | input.money, parse.money | 1..2 | текст |
| input_format | test_format | 2..* | текст |
| get_image_info |  | 2 | текст |
| invert_colors |  | 4 | текст |
| crop_to_circle |  | 5 | текст |
| crop_to_ovale |  | 6 | текст |
| crop_image |  | 8 | текст |
| scale_image |  | 6 | текст |
| change_opacity |  | 5 | текст |
| change_brightness |  | 5 | текст |
| change_contrast |  | 5 | текст |
| rotate_angle |  | 5 | текст |
| gray_scale |  | 4 | текст |
| to_jpg |  | 5 | текст |
| directory.directory_files | directory_files, counter_files, directory.counter_files | 1 | текст |
| get_current_directory |  | * | текст |
| exist_subdirectory | exist_directory, directory.exist | 1|2 | текст |
| create_directory | directory.create | 1 | текст |
| delete_directory | directory.delete | 1 | текст |
| copy_directory | directory.copy | 2 | текст |
| rename_directory | directory.rename | 2 | текст |
| get_higher_directory | directory.get_higher_directory | * | текст |
| tables.fields_counter | tables.fields | * | текст |
| tables.exist_table | tables.exist, exist_table | * | текст |
| tables.field_name | field_name | * | текст |
| tables.field_user_name | field_user_name | 2 | текст |
| file.fields_counter | file.fields | 2 | текст |
| file.exist_file | exist_file, file.exist, file_exist | 2 | текст |
| file.search_in_file | search_in_file | 4 | текст |
| file.get_image_parameters | get_image_parameters, file.image_parameters, image_parameters | 2 | текст |
| file.counter | file.records, records, counter_of_records | * | текст |
| file.counter_value_field | counter_value_field, counter_value_field_in_file, exist_in_file | 3 | текст |
| file.max_field | max_field | 2 | текст |
| file.min_field | min_field | 2 | текст |
| file.average_field | average_field | 2 | текст |
| file.creation_time | creation_time | 2 | текст |
| file.last_access_time | last_access_time | 2 | текст |
| file.set_last_access_time | set_last_access_time | 3 | текст |
| file.last_write_time | last_write_time | 2 | текст |
| file.sum | file.sum_field | 2|3 | текст |
| date | date.current_date, current_date | *..4 | текст |
| date.current_day | current_day | * | текст |
| date.current_month | current_month | * | текст |
| date.current_year | current_year | * | текст |
| date.current_date_long | current_date_long, date.current_long, current_long | * | текст |
| date.current_date_short | current_date_short, current_short, date.current_short | * | текст |
| date.utc | utc | * | текст |
| date.days_in_month | days_in_month | 2 | текст |
| date.current_time | current_time | * | текст |
| date.current_time_pmam | current_time_pmam | * | текст |
| date.current_ticks | current_ticks | * | текст |
| date.strings_to_dateformat | strings_to_dateformat, date.string_to_dateformat, string_to_dateformat | 3|4 | текст |
| date.date_format | date_format | 2|3 | текст |
| date.add_days | add_days | 2|3 | текст |
| add_hours | date.add_hours | 2 | текст |
| add_minutes | date.add_minutes | 2|3 | текст |
| add_seconds | date.add_seconds | 2|3 | текст |
| add_months | date.add_months | 2|3 | текст |
| add_years | date.add_years | 2|3 | текст |
| add_years_months_days_hours_minutes_seconds | date.add_years_months_days_hours_minutes_seconds, add_yyyy_mm_dd_hh_mm_ss, date.aadd_yyyy_mm_dd_hh_mm_ss, date.add_yyyy_mm_dd_hh_mm_ss | 7|8 | текст |
| day_of_week | date.day_of_week | 1|2 | текст |
| day_of_year | date.day_of_year | 1|2 | текст |
| week_of_date | date.week_of_date, week_of_year, date.week_of_year | 1|2 | текст |
| day_of_date | date.day_of_date | 1|2 | текст |
| month_of_date | date.month_of_date | 1|2 | текст |
| year_of_date | date.year_of_date | 1|2 | текст |
| date.compare |  | 2|3 | текст |
| date.in_interval | date.interval | 3|4 | текст |
| datetime | date.datetime | 2 | текст |
| diff_days | date.diff_days | 2|3 | текст |
| diff_months | date.diff_months | 2|3 | текст |
| diff_dates | date.diff_dates | 2|3 | текст |
| music_player_duration |  | * | текст |
| sound_player_duration |  | * | текст |
| music_player_position |  | * | текст |
| sound_player_position |  | * | текст |
| form.tile_color | form.color | 2 | текст |
| form.tile_text | form.text, form.get_tile_text, form.get_text | 1|2 | текст |
| form.exchange_text |  | 3 | текст |
| form.tile_x | form.x, form.get_tile_x, form.get_x | 2 | текст |
| form.tile_y | form.y, form.get_tile_y, form.get_y | 2 | текст |
| form.get_touch_position | form.touch_position | * | текст |
| draw.get_x_touch_virtual | draw.x_touch_virtual, draw.touch_virtual_x | * | текст |
| draw.get_x_touch | draw.x_touch | * | текст |
| draw.get_y_touch_virtual | draw.y_touch_virtual, draw.touch_virtual_y | * | текст |
| draw.get_y_touch | draw.y_touch | * | текст |
| draw.get_text_parameters | draw.text_parameters | 2 | текст |
| draw.get_text_width | draw.text_width | 2 | текст |
| draw.get_text_height | draw.text_height | 2 | текст |
| draw.get_width | draw.width | * | текст |
| draw.get_height | draw.height | * | текст |
| draw.get_transparent | draw.transparent | * | текст |
| draw.set_transparent |  | 2 | текст |
| draw.get_x1 | draw.x1 | * | текст |
| draw.get_y1 | draw.y1 | * | текст |
| draw.get_x2 | draw.x2 | * | текст |
| draw.get_y2 | draw.y2 | * | текст |
| draw.get_radius |  | * | текст |
| draw.set_x1 |  | 2 | текст |
| draw.set_x2 |  | 2 | текст |
| draw.set_y1 |  | 2 | текст |
| draw.set_y2 |  | 2 | текст |
| draw.get_color | draw.color | * | текст |
| draw.set_visible |  | 2 | текст |
| draw.get_visible | draw.visible | 1 | текст |
| draw.set_color |  | 2 | текст |
| draw.get_bgcolor |  | * | текст |
| draw.set_bgcolor |  | 2 | текст |
| draw.set_text |  | 2 | текст |
| draw.set_width |  | 2 | только контракт |
| draw.set_height |  | 2 | только контракт |
| draw.set_radius |  | 2 | только контракт |
| draw.set_size |  | 2 | только контракт |
| only_content | content | * | текст |
| as_is |  | * | текст |
| start_diagnose |  | * | текст |
| stop_diagnose |  | * | текст |
| json.object |  | 0 | текст |
| json.array |  | 0 | пример |
| json.valid |  | 1 | текст |
| json.get |  | 2|3 | пример |
| json.set |  | 3|4 | пример |
| json.add |  | 3|4 | текст |
| json.remove |  | 2 | пример |
| json.count |  | 1|2 | текст |
| json.type |  | 1|2 | текст |
| notification.status |  | 1 | текст |
| notification.count |  | 0 | текст |
| notification.can_exact |  | 0 | текст |
| notification.can_post |  | 0 | текст |
| string.url_encode | url_encode | 1 | текст |
| string.url_decode | url_decode | 1 | текст |
| string.base64_encode | base64_encode | 1 | текст |
| string.base64_decode | base64_decode | 1 | текст |
| string.sha256 | sha256 | 1 | текст |
| string.uuid | uuid | 0 | текст |
| string.regex_match | regex_match | 2 | текст |
| string.regex_extract | regex_extract | 2..3 | текст |
| string.regex_replace | regex_replace | 3 | текст |
| string.pad_left | pad_left | 2..3 | текст |
| string.pad_right | pad_right | 2..3 | текст |

## Блоки (структура скрипта)

Определения блоков хранятся в blocks.def. Колонки: слово начала и слово конца; `Prefix` значит «достаточно начала слова», `Exact` значит «слово целиком». Примеры из рабочих скриптов: `SECTION init ... END`, `FORM 1 ... END`, `popupmenu topmenu ... END popupmenu`. SCENE устроена особо (scene.def): `SCENE=<имя>` открывает, `END SCENE` закрывает; сцена также заканчивается там, где начинается следующая, и в конце файла. Слово, начинающееся с начала имени блока, воспринимается как блок, поэтому имена команд не должны так начинаться (раньше `dial` путалось с DIALOG; теперь DIALOG требует слово `dialog` целиком).

| Блок | Начало | Конец |
|---|---|---|
| SECTION | sec (Prefix) | sec (Prefix) |
| ACTION | act (Prefix) | act (Prefix) |
| MENU | menu (Prefix) | menu (Exact) |
| LIST | list (Prefix) | list (Exact) |
| DIALOG | dialog (Exact) | dia (Prefix) |
| FORM | form (Prefix) | form (Exact) |
| POPUPMENU | popupmenu (Prefix) | popupmenu (Exact) |
| TEXTS | TEXTS (строка целиком или `TEXTS language=...`) | END |

TEXTS (с 19.12.2026) не входит в blocks.def: его читает загрузчик скрипта, каждый ключ становится переменной `#ключ`. Пример и правила: L_DICTIONARY.md.
