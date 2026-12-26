# BaselScript: справочник. I. Функции `$name(...)`

Источник: `functions.def` (Windows, system/language), 289 записей. Метка [контракт] = имя, псевдонимы и число параметров прочитаны из файла; поведение и результат запуском не проверены, кроме отмеченных [запуск].

Вызов: `#r=$имя(параметры)`. Функция не команда: перед именем всегда `$`. Рекомендуется писать каноническое имя, а не псевдоним.

Число параметров: `*` = не ограничено/не проверяется, `2` = ровно 2, `2|4` = 2 или 4, `1..3` = от 1 до 3, `2..*` = не меньше 2, `*..2` = не больше 2. Требование: `ApplicationDatabase` = нужен `db_use`, `Canvas` = графическая сцена.

**Значение внутри текста** [запуск, Windows и Android, 25.12.2026]: вместо `$concat("t",#k)` писать `"t#(k)"`. `#(имя)` в кавычках заменяется значением переменной, `#(a[#i])` элементом массива. С 26.12.2026 внутри скобок может стоять и слово словаря, `"#(@|_number_of_tries): #(n)/#(all)"` (все формы `@key`, `@_key`, `@|key`, `@|_key`, а также `§|_#name`), и знак: `#(~quotes)`, `#(~newline)`. `~newline` и `;` можно писать прямо в тексте: `"строка 1~newlineстрока 2"`, `"1;BMW;60000"`. Работает в присваивании, `message`, `trace`, `log`, `id=`, `name=`, `text=`. Не работает в условиях `if`/`while`, в `call sec=`: сначала положить значение в переменную. В `array ... value=("#(@|_key)")` элемент остаётся пустым. Внутри скобок ничего не вычислять. Длинный текст переносится знаком `\` в конце строки. Знаки юникода писать прямо в тексте; код `U+231B` раскрывается, если в тексте есть `#(имя)`. `$concat(...)` нужен только для вызовов функций, имени переменной из частей (`$concat("#","t_",#k)`) и текста из одних кодов `U+xxxx`. В программах до 26.12.2026 `#(@key)` и `#(~знак)` не работают; имена `con`, `conc`, `concate`, `string.concate` устарели.

**Место на карте** [запуск, Windows, 26.12.2026]: `$distance(#lat1,#lon1,#lat2,#lon2,"m",0)` расстояние (`"km"` или `"m"`, затем знаки после точки), `$bearing(#lat1,#lon1,#lat2,#lon2,0)` направление от первой точки ко второй в градусах: 0 север, 90 восток, 180 юг, 270 запад. Оба считают по земному шару; не писать для этого формулы с sin/cos. Стрелка компаса: `#a=#bearing-#_compass`.

Проверено запуском (MED_REMINDER и др.): `$concat(...)`, `$notification.count()`, `$current_ticks()`.


## array

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$array.add` | array.add_element | 2 | None |
| `$array.arrays_are_equell` | array.2_arrays_are_equell | 3 | None |
| `$array.clear` |  | 1 | None |
| `$array.contains` | array.contains_in_array | 2 | None |
| `$array.count_of_string` | array.count_of_substring, array.number_of_string, array.get_count_of_string, array.get_number_of_string | 2 | None |
| `$array.count_of_value` | array.get_count_of_value | 2 | None |
| `$array.counter` | array.get_counter, array.get_counter_array, array.length, array.get_length, array.get_length_array | * | None |
| `$array.get_first_index` | array.get_index, get_first_index, get_index | 2 | None |
| `$array.max` | array.get_max | * | None |
| `$array.min` | array.get_min | * | None |
| `$array.sum` | array.get_sum | * | None |

## date

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$date.add_days` | add_days | 2\|3 | None |
| `$date.compare` |  | 2\|3 | None |
| `$date.current_date_long` | current_date_long, date.current_long, current_long | * | None |
| `$date.current_date_short` | current_date_short, current_short, date.current_short | * | None |
| `$date.current_day` | current_day | * | None |
| `$date.current_month` | current_month | * | None |
| `$date.current_ticks` | current_ticks | * | None |
| `$date.current_time` | current_time | * | None |
| `$date.current_time_pmam` | current_time_pmam | * | None |
| `$date.current_year` | current_year | * | None |
| `$date.date_format` | date_format | 2\|3 | None |
| `$date.days_in_month` | days_in_month | 2 | None |
| `$date.in_interval` | date.interval | 3\|4 | None |
| `$date.strings_to_dateformat` | strings_to_dateformat, date.string_to_dateformat, string_to_dateformat | 3\|4 | None |
| `$date.utc` | utc | * | None |

## directory

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$directory.directory_files` | directory_files, counter_files, directory.counter_files | 1 | None |

## draw

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$draw.get_bgcolor` |  | * | Canvas |
| `$draw.get_color` | draw.color | * | None |
| `$draw.get_height` | draw.height | * | Canvas |
| `$draw.get_radius` |  | * | None |
| `$draw.get_text_height` | draw.text_height | 2 | None |
| `$draw.get_text_parameters` | draw.text_parameters | 2 | None |
| `$draw.get_text_width` | draw.text_width | 2 | None |
| `$draw.get_transparent` | draw.transparent | * | Canvas |
| `$draw.get_visible` | draw.visible | 1 | Canvas |
| `$draw.get_width` | draw.width | * | Canvas |
| `$draw.get_x1` | draw.x1 | * | None |
| `$draw.get_x2` | draw.x2 | * | None |
| `$draw.get_x_touch` | draw.x_touch | * | None |
| `$draw.get_x_touch_virtual` | draw.x_touch_virtual, draw.touch_virtual_x | * | None |
| `$draw.get_y1` | draw.y1 | * | None |
| `$draw.get_y2` | draw.y2 | * | None |
| `$draw.get_y_touch` | draw.y_touch | * | None |
| `$draw.get_y_touch_virtual` | draw.y_touch_virtual, draw.touch_virtual_y | * | None |
| `$draw.set_bgcolor` |  | 2 | Canvas |
| `$draw.set_color` |  | 2 | Canvas |
| `$draw.set_text` |  | 2 | Canvas |
| `$draw.set_transparent` |  | 2 | Canvas |
| `$draw.set_visible` |  | 2 | Canvas |
| `$draw.set_x1` |  | 2 | None |
| `$draw.set_x2` |  | 2 | None |
| `$draw.set_y1` |  | 2 | None |
| `$draw.set_y2` |  | 2 | None |

## file

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$file.average_field` | average_field | 2..4 | None |
| `$file.counter` | file.records, records, counter_of_records | * | None |
| `$file.counter_value_field` | counter_value_field, counter_value_field_in_file, exist_in_file | 3 | None |
| `$file.creation_time` | creation_time | 2 | None |
| `$file.exist_file` | exist_file, file.exist, file_exist | 2 | None |
| `$file.fields_counter` | file.fields | 2 | None |
| `$file.get_image_parameters` | get_image_parameters, file.image_parameters, image_parameters | 2 | None |
| `$file.last_access_time` | last_access_time | 2 | None |
| `$file.last_write_time` | last_write_time | 2 | None |
| `$file.max_field` | max_field | 2 | None |
| `$file.min_field` | min_field | 2 | None |
| `$file.search_in_file` | search_in_file | 4 | None |
| `$file.set_last_access_time` | set_last_access_time | 3 | None |
| `$file.sum` | file.sum_field | 2\|3 | None |

## form

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$form.exchange_text` |  | 3 | None |
| `$form.get_touch_position` | form.touch_position | * | None |
| `$form.tile_color` | form.color | 2 | None |
| `$form.tile_text` | form.text, form.get_tile_text, form.get_text | 1\|2 | None |
| `$form.tile_x` | form.x, form.get_tile_x, form.get_x | 2 | None |
| `$form.tile_y` | form.y, form.get_tile_y, form.get_y | 2 | None |

## hash_array

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$hash_array.get_value` | hash_array.value, hash.get_value, hash.value | 2 | None |
| `$hash_array.length` | hash.length, hash.get_length, hash_array.get_length | * | None |

## json

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$json.add` |  | 3\|4 | None |
| `$json.array` |  | 0 | None |
| `$json.count` |  | 1\|2 | None |
| `$json.get` |  | 2\|3 | None |
| `$json.object` |  | 0 | None |
| `$json.remove` |  | 2 | None |
| `$json.set` |  | 3\|4 | None |
| `$json.type` |  | 1\|2 | None |
| `$json.valid` |  | 1 | None |

## math

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$math.abs` | abs | * | None |
| `$math.abs_diff` | abs_diff, math.abs_dif, abs_dif | 2 | None |
| `$math.arccos` | arccos | *..3 | None |
| `$math.arcsin` | arcsin | *..3 | None |
| `$math.bin_to_decimal` | bin_to_decimal, math.convert_bin_to_decimal, convert_bin_to_decimal | * | None |
| `$math.cbrt` | cbrt | *..3 | None |
| `$math.cos` | cos | *..3 | None |
| `$math.cosec` | cosec | *..3 | None |
| `$math.cosech` | cosech | *..3 | None |
| `$math.cosh` | cosh | *..3 | None |
| `$math.cotan` | cotan | *..3 | None |
| `$math.coth` | coth | *..3 | None |
| `$math.decimal` | decimal, math.dec, dec | * | None |
| `$math.decimal_to_bin` | decimal_to_bin, math.convert_decimal_to_bin, convert_decimal_to_bin | * | None |
| `$math.decimal_to_hex` | decimal_to_hex, math.Convert_decimal_to_hex, convert_decimal_to_hex | * | None |
| `$math.factorial` | factorial | * | None |
| `$math.hex_to_decimal` | hex_to_decimal, math.convert_hex_to_decimal, convert_hex_to_decimal | * | None |
| `$math.is_divisible_by_n` | is_divisible_by_n | 2 | None |
| `$math.log` | log | *..3 | None |
| `$math.log10` | log10 | *..3 | None |
| `$math.log2` | log2 | *..3 | None |
| `$math.max` | max | 2 | None |
| `$math.min` | min | 2 | None |
| `$math.odd` | odd | * | None |
| `$math.random` | random | 2\|4 | None |
| `$math.random_color` | random_color | * | None |
| `$math.random_fullcolor` | random_fullcolor, math.fullcolor, fullcolor | * | None |
| `$math.round` | round | *..3 | None |
| `$math.round_down` | round_down | 2 | None |
| `$math.round_up` | round_up | 2 | None |
| `$math.sec` | sec | *..3 | None |
| `$math.sech` | sech | *..3 | None |
| `$math.sin` | sin | *..3 | None |
| `$math.sinh` | sinh | *..3 | None |
| `$math.sqrt` | sqrt | 1..3 | None |
| `$math.start_random` | start_random | * | None |
| `$math.tan` | tan | *..3 | None |
| `$math.tanh` | tanh | *..3 | None |
| `$math.truncate` | truncate, math.trunkate, trunkate, math.trunc, trunc | * | None |

## money

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$money.input` | input.money, parse.money | 1..2 | None |

## notification

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$notification.can_exact` |  | 0 | None |
| `$notification.can_post` |  | 0 | None |
| `$notification.count` |  | 0 | None |
| `$notification.status` |  | 1 | None |

## string

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$string.concate` | concate, concat, conc, con | * | None |
| `$string.counter_of_symbol` | counter_of_symbol | 2 | None |
| `$string.decrypt` | string.decode, decrypt, decode | * | None |
| `$string.delete_extention` | file.delete_extention, delete_extention | * | None |
| `$string.emailvalid` | emailvalid | * | None |
| `$string.enclose_in_double_quotes` | enclose_in_double_quotes | * | None |
| `$string.encrypt` | string.encode, encrypt, encode | * | None |
| `$string.format` | format | 2..3 | None |
| `$string.get_contrasting_color` | rgb_contrast | 1 | None |
| `$string.get_extention` | file.get_extention, get_extention | * | None |
| `$string.insert_after_index` | insert_after_index | 3 | None |
| `$string.insert_after_substr` | insert_after_substr | 3 | None |
| `$string.insert_separator` | insert_separator | * | None |
| `$string.is_integer` | is_integer | * | None |
| `$string.is_lower` | is_lower | * | None |
| `$string.is_number` | is_number | * | None |
| `$string.is_numeric` | is_numeric | * | None |
| `$string.is_text` | is_text | * | None |
| `$string.is_upper` | is_upper | * | None |
| `$string.length` | length, string.get_length, get_length | * | None |
| `$string.md5` | md5 | * | None |
| `$string.money` | money, format.money | 1..4 | None |
| `$string.position` | position, string.position_substring, position_substring, indexof | 2 | None |
| `$string.repeat` | repeat | 2 | None |
| `$string.replace` | replace | 3\|4 | None |
| `$string.reverse` | reverse | * | None |
| `$string.rgb_random` | rgb_random | * | None |
| `$string.trim` | trim | * | None |
| `$string.trim_end` | trim_end | * | None |
| `$string.trim_leading_symbols` | trim_leading_symbols | 2 | None |
| `$string.trim_start` | trim_start | * | None |
| `$string.trim_trailing_symbols` | trim_trailing_symbols | 2 | None |
| `$string.upper_first` | upper_first, first_to_upper | * | None |

### string: интернет и данные

Вызов: `$имя(параметр1,параметр2)`, параметры через запятую. Тест: `17_12_test_function_web`.

| Функция | Что делает | Пример |
|---|---|---|
| `$url_encode(text)` / `$url_decode(text)` | экранирование для адреса (пробелы, кириллица, `&`) | `#q=$url_encode(#city)` перед `http_get` |
| `$base64_encode(text)` / `$base64_decode(text)` | Base64 (UTF-8) | `#b=$base64_encode("Hello")` |
| `$sha256(text)` | хэш SHA-256, 64 символа, строчные | `#h=$sha256(#password)` |
| `$uuid()` | новый случайный идентификатор | `#id=$uuid()` |
| `$regex_match(text,pattern)` | 1, если шаблон найден, иначе 0 | `if $regex_match(#s,"^[0-9]+$") == 1` |
| `$regex_extract(text,pattern[,group])` | найденный текст или группа (по умолчанию 0); пусто, если нет совпадения | `#n=$regex_extract(#s,"([0-9]+)",1)` |
| `$regex_replace(text,pattern,replacement)` | замена; в замене `\1` = первая группа | `#d=$regex_replace(#iso,"([0-9]+)-([0-9]+)-([0-9]+)","\3.\2.\1")` |
| `$pad_left(text,width[,char])` | дополняет слева до ширины (по умолчанию нулями) | `$pad_left(7,3)` -> `007`; время: `$pad_left(#min,2)` |
| `$pad_right(text,width[,char])` | дополняет справа (по умолчанию пробелами) | `$pad_right(ab,5,".")` -> `ab...` |

Для десятичных знаков и сумм остаются `$format` и `$money`; `pad_left` только добавляет символы.

## tables

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$tables.exist_table` | tables.exist, exist_table | * | None |
| `$tables.field_name` | field_name | * | None |
| `$tables.field_user_name` | field_user_name | 2 | None |
| `$tables.fields_counter` | tables.fields | * | None |

## (без группы)

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$add_extention` | string.add_extention, file.add_extention | 2 | None |
| `$add_hours` | date.add_hours | 2 | None |
| `$add_leading_symbols` | string.add_leading_symbols | 2\|3 | None |
| `$add_minutes` | date.add_minutes | 2\|3 | None |
| `$add_months` | date.add_months | 2\|3 | None |
| `$add_seconds` | date.add_seconds | 2\|3 | None |
| `$add_string` | string.add_string, string.add | 2 | None |
| `$add_years` | date.add_years | 2\|3 | None |
| `$add_years_months_days_hours_minutes_seconds` | date.add_years_months_days_hours_minutes_seconds, add_yyyy_mm_dd_hh_mm_ss, date.aadd_yyyy_mm_dd_hh_mm_ss, date.add_yyyy_mm_dd_hh_mm_ss | 7\|8 | None |
| `$all_substrings_between` | all_substr_between, string.all_substrings_between, string.all_substr_between, get_all_substrings_between, string.get_all_substrings_between | 3 | None |
| `$as_is` |  | * | None |
| `$change_brightness` |  | 5 | None |
| `$change_contrast` |  | 5 | None |
| `$change_opacity` |  | 5 | None |
| `$char_to_int` | string.char_to_int, convert_char_to_int, string.convert_char_to_int | * | None |
| `$compute` | string.compute, compute_string, string.compute_string | 1..3 | None |
| `$concate2` | concat2 | * | None |
| `$cont` | contains, string.contains | 2..3 | None |
| `$contains_number` | string.contains_number | * | None |
| `$convert_to_color` | color, string.convert_to_color | * | None |
| `$copy_directory` | directory.copy | 2 | None |
| `$count_occurrrence` | count_occurr, count_contains, string.count_occurr | 2 | None |
| `$count_of_substring` | string.count_of_substring | 2 | None |
| `$create_directory` | directory.create | 1 | None |
| `$crop_image` |  | 8 | None |
| `$crop_to_circle` |  | 5 | None |
| `$crop_to_ovale` |  | 6 | None |
| `$date` | date.current_date, current_date | *..4 | None |
| `$datetime` | date.datetime | 2 | None |
| `$day_of_date` | date.day_of_date | 1\|2 | None |
| `$day_of_week` | date.day_of_week | 1\|2 | None |
| `$day_of_year` | date.day_of_year | 1\|2 | None |
| `$delete_directory` | directory.delete | 1 | None |
| `$delete_last_symbol` | string.delete_last_symbol | * | None |
| `$diff_dates` | date.diff_dates | 2\|3 | None |
| `$diff_days` | date.diff_days | 2\|3 | None |
| `$diff_months` | date.diff_months | 2\|3 | None |
| `$enclose_in_symbols` | string.enclose_in_symbols | 3 | None |
| `$ends_with` | string.ends_with | 2\|3 | None |
| `$exist_field` | field.exist_field | * | None |
| `$exist_subdirectory` | exist_directory, directory.exist | 1\|2 | None |
| `$get_current_directory` |  | * | None |
| `$get_default_value` | default_value | 3 | None |
| `$get_height_virtual` | height_virtual, get_virtual_height, virtual_height | * | None |
| `$get_higher_directory` | directory.get_higher_directory | * | None |
| `$get_image_info` |  | 2 | None |
| `$get_screen_height` | screen_height, get_height_screen, height_screen | * | None |
| `$get_screen_resolution` | screen_resolution, get_resolution, resolution | * | None |
| `$get_screen_width` | screen_width, get_width_screen, width_screen | * | None |
| `$get_unit` | get_os, unit, os | * | None |
| `$get_width_virtual` | width_virtual, get_virtual_width, virtual_width | * | None |
| `$gray_scale` |  | 4 | None |
| `$input_format` | test_format | 2..* | None |
| `$int_to_char` | string.int_to_char, convert_int_to_char, string.convert_int_to_char | * | None |
| `$invert_colors` |  | 4 | None |
| `$key_length` | key | * | None |
| `$lower` | string.lower, to_lower, string.to_lower | *..3 | None |
| `$message` | get_message | 2..* | None |
| `$message_lower` | get_message_lower, message_to_lower, get_message_to_lower | * | None |
| `$message_upper` | get_message_upper, message_to_upper, get_message_to_upper | * | None |
| `$month_of_date` | date.month_of_date | 1\|2 | None |
| `$music_player_duration` |  | * | None |
| `$music_player_position` |  | * | None |
| `$only_content` | content | * | None |
| `$position_n_substring` | string.position_n_substring, position_n_substr, string.position_n_substr | 3 | None |
| `$distance` | math.distance | 4..7 | None |
| `$bearing` | math.bearing | 4..6 | None |
| `$pow` | math.pow | 2..4 | None |
| `$prepaire` |  | * | None |
| `$reduce_spaces` | string.reduce_spaces | * | None |
| `$remove_double_quotes` | string.remove_double_quotes | * | None |
| `$remove_first_last_symbols` | string.remove_first_last_symbols | 3 | None |
| `$remove_quotes` | string.remove_quotes | * | None |
| `$remove_spaces` | string.remove_spaces | * | None |
| `$remove_symbol` | remove_symbols, string.remove_symbol, string.remove_symbols | 2 | None |
| `$rename_directory` | directory.rename | 2 | None |
| `$replace_between` | string.replace_between, replace_substring_between, string.replace_substring_between | 4 | None |
| `$rgb_to_hex` | string.rgb_to_hex, convert_rgb_to_hex, string.convert_rgb_to_hex | 3 | None |
| `$rotate_angle` |  | 5 | None |
| `$scale_image` |  | 6 | None |
| `$sound_player_duration` |  | * | None |
| `$sound_player_position` |  | * | None |
| `$split_to_array` | string.split_to_array | 2 | None |
| `$split_to_fields` | string.split_to_fields | 2..* | None |
| `$split_to_string` | string.split_to_string | 2 | None |
| `$split_with_separators` | string.split_with_separators, split_using_separators, string.split_using_separators | 2 | None |
| `$sql_message` | sql_mes, get_sql_message | 3 | ApplicationDatabase |
| `$start_diagnose` |  | * | None |
| `$starts_with` | start_with, string.starts_with, string.start_with | 2\|3 | None |
| `$stop_diagnose` |  | * | None |
| `$substr` | substring, get_substr, get_substring, string.substr, string.get_substr, string.get_substring, string.substring | 2..3 | None |
| `$substr_between` | string.substr_between, string.get_substr_between, substring_between, string.substring_between, string.get_substring_between | 3 | None |
| `$to_degrees` | math.to_degrees | 1\|2 | None |
| `$to_jpg` |  | 5 | None |
| `$to_radians` | math.to_radians | 1\|2 | None |
| `$unicode_to_string` | string.unicode_to_string, convert_unicode_to_string, string.convert_unicode_to_string | * | None |
| `$upper` | string.upper, to_upper, string.to_upper | *..3 | None |
| `$value` | get_value | * | None |
| `$week_of_date` | date.week_of_date, week_of_year, date.week_of_year | 1\|2 | None |
| `$year_of_date` | date.year_of_date | 1\|2 | None |


## дополнение 26.12.2026

| Функция | Псевдонимы | Параметры | Требование |
|---|---|---|---|
| `$math.clamp` | clamp | 3 | None |
| `$array.get` | array.get_element | 2 | None |
| `$array.join` | array.join_elements | 2..3 | None |
| `$draw.set_width` |  | 2 | Canvas |
| `$draw.set_height` |  | 2 | Canvas |
| `$draw.set_radius` |  | 2 | Canvas |
| `$draw.set_size` |  | 2 | Canvas |
| `$string.url_encode` | url_encode | 1 | None |
| `$string.url_decode` | url_decode | 1 | None |
| `$string.base64_encode` | base64_encode | 1 | None |
| `$string.base64_decode` | base64_decode | 1 | None |
| `$string.sha256` | sha256 | 1 | None |
| `$string.uuid` | uuid | 0 | None |
| `$string.regex_match` | regex_match | 2 | None |
| `$string.regex_extract` | regex_extract | 2..3 | None |
| `$string.regex_replace` | regex_replace | 3 | None |
| `$string.pad_left` | pad_left | 2..3 | None |
| `$string.pad_right` | pad_right | 2..3 | None |
