# BaselScript: полный справочник

Это один файл со всем справочником BaselScript (склеен из файлов репозитория, чтобы вставить его в чат целиком). Используйте только описанные здесь команды и функции, ничего не выдумывайте. Если нужного нет, так и скажите.


=== ФАЙЛ START.md ===

# BaselScript: current reference (2026-12-21)

READ THIS FIRST. This layer is newer than the rest of the repository (2026-09-02).
Where it conflicts with `semantics/`, `patterns/` or older examples, this layer wins.

1. Always read M_RULES.md.
2. Read the topic files that match the task.
3. Before writing any command, look up its exact parameters in BASELSCRIPT_REFERENCE.md. Entries marked (?) are unconfirmed.
4. Z_CONTRACT.md lists EVERY action and function the interpreter knows. If a name is there, it exists; if it is not there, it does not exist.
5. If a capability seems missing, search this layer before saying BaselScript cannot do it.
6. If it is really not documented, tell the user. Never invent a command.

## Quick routing
- location, GPS, "where am I", parking, distance: F_NOTIFY_TIMERS.md + BASELSCRIPT_REFERENCE.md (get_location, start_compass)
- sensors, camera, contacts, internet: K_DEVICE.md
- reminders, notifications: F_NOTIFY_TIMERS.md
- texts in several languages, translation, TEXTS block, language menu: L_DICTIONARY.md


## What BaselScript can do (one line each; details in the files)
- Screens: FORM, LIST, MENU, DIALOG, buttons, text, input, images, auto layout (E_SCREEN.md)
- Control flow: scenes, sections, call, if/while/for/foreach/switch, timers (D_FLOW.md, F_NOTIFY_TIMERS.md)
- Files and folders: read/write/rewrite records, directories, search, backup, share (B_FILES.md, C_FOLDERS.md, F_NOTIFY_TIMERS.md)
- Database: SQLite via SQL_* commands (A_SQL.md)
- Reminders: notification_schedule, repeat daily/weekly, notification_cancel (F_NOTIFY_TIMERS.md)
- Phone: location (get_location), compass, sensors, camera/photo, contacts, calendar, battery, network, flashlight, dial, sms, speak (K_DEVICE.md, F_NOTIFY_TIMERS.md)
- Internet: http_get/http_post, download, JSON (K_DEVICE.md)
- Documents: create_pdf, show_pdf (in BASELSCRIPT_REFERENCE.md)
- Graphics and charts: draw, canvas, CHART_* (G_GRAPHICS.md)
- Security: CRYPTO_*, SQL_SECURITY_* (H_SECURITY.md)
- Texts in several languages: `TEXTS ... END` block in the script, common words from the app texts `system/texts` (L_DICTIONARY.md). Never `if #config_language ==` branches, never `_dictionary` / `_mydictionary`
- Strings, math, dates, arrays, hash arrays: 280+ functions (I_FUNCTIONS.md, J_ARRAYS.md, Z_CONTRACT.md)
Android-only features do nothing on Windows; see K_DEVICE.md.

## Files
- оглавление разделов
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/00_INDEX.md
- база данных SQL
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/A_SQL.md
- файлы и записи
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/B_FILES.md
- папки
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/C_FOLDERS.md
- условия, циклы, вызовы
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/D_FLOW.md
- экраны, формы, меню, списки
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/E_SCREEN.md
- напоминания, таймеры, GPS, компас, резервные копии, share
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/F_NOTIFY_TIMERS.md
- графика
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/G_GRAPHICS.md
- шифрование и доступ
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/H_SECURITY.md
- функции
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/I_FUNCTIONS.md
- массивы
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/J_ARRAYS.md
- устройство, датчики, камера, контакты, сеть
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/K_DEVICE.md
- тексты на разных языках: блок TEXTS, тексты приложения
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/L_DICTIONARY.md
- обязательные правила, читать всегда
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/M_RULES.md
- команды с примерами из 329 рабочих скриптов
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/BASELSCRIPT_REFERENCE.md
- every action and function, complete list
  https://raw.githubusercontent.com/BaselFil/baselscript-training/main/reference/current/Z_CONTRACT.md


=== ФАЙЛ M_RULES.md ===

# BaselScript: справочник. M. Правила написания скриптов

Этот файл не описывает команды — он описывает, **как ими пользоваться, чтобы скрипт не падал**.
Все правила выведены из реальных поломок, дата в скобках. Для КИ: соблюдать молча, не спрашивая.

## Файлы

1. **Форма объявления только одна:** `file id=ИМЯ record=(#a,#b) dir=ПАПКА`.
   Варианты `name=` и `directory=` встречаются в старых примерах, но дают
   «unknow parameter record». (16.12.2026)
2. **Перед `read` проверять, что файл есть:** `if $exist_file(#dir,ИМЯ) == 1`.
   Иначе в журнал при каждом запуске пишется «file ... not exist». (16.12.2026)
3. **`read` на несуществующем файле не обнуляет `#_counter_of_records`.** Счётчик
   выставлять самому: `#n=0`, и только внутри проверки `#n=#_counter_of_records`.
4. **Запись в середину файла невозможна.** Изменить или удалить запись — только
   `rewrite` в другой файл и обратно, с секцией, где решается судьба каждой записи
   (`#_skip_record=1` пропускает). Команда `copy` для возврата не годится. (15.12.2026)
5. **Число полей в `record=(...)` менять нельзя без удаления старого файла.**
   Старые строки прочитаются со сдвигом.
6. **Разделитель — точка с запятой.** Любой текст от пользователя чистить:
   `#t=$string.replace(#t,";"," ")`.

## Даты и планировщик

7. **`notification_schedule at=` принимает только `yyyy-MM-dd HH:mm[:ss]`.**
   Результат `$date.add_days` и подобных приводить к виду явно:
   `#d=$date.date_format(#d,"yyyy-MM-dd")`. (16.12.2026)
8. **Время в прошлом — отказ, а не сбой:** «scheduled time must be in the future».
   Первое срабатывание планировать на завтра, если сегодняшнее время могло пройти.
9. **Имя задания должно быть устойчивым и без лишних знаков.** Из телефонного номера:
   `$regex_replace(#phone,"[^0-9]","")`. Повторная постановка того же имени заменяет
   задание, а не добавляет второе.

## Команды устройства

10. **Всем `pick_*` давать непустое начальное значение.** `pick_time time=#t` с пустым
    `#t` роняет скрипт с IndexOutOfRangeException. (16.12.2026)
11. **После каждой команды с `sec=` первым делом проверять `#_device_result != 1`**
    и показывать `#_device_error`. Отмена пользователем — это `cancelled`, не ошибка.
12. **К `http_*`, `pick_file`, `take_photo`, `contacts_list` добавлять
    `onerror_section=`.** Без него ошибка видна только в переменной.
13. **Перед сетевым запросом проверять связь:** `get_network`, затем
    `if #_network_online != 1`. Ждать истечения времени ожидания — плохой ответ пользователю.
14. **Скрипты только для Android начинать с проверки** `#os=$get_os()` и выходить
    под Windows. Исключение: `http_get` и `http_post` работают и там.

## Экран и рисование

15. **У нарисованной кнопки `sec=` должен стоять и на прямоугольнике, и на подписи.**
    Нажатие попадает в верхнюю плитку, и подпись без `sec=` его проглатывает:
    кнопка «срабатывает через раз». (16.12.2026)
16. **Нарисованные кнопки делать крупными.** Половина ширины экрана на 70 точек
    высоты — надёжно, 150 на 70 — уже нет.
17. **Поворот экрана: либо две раскладки, либо одна в квадрате 800×800.**
    Холст в портрете 800×1280, в альбоме 1280×800; общий у них только квадрат.
    Если сцена не перестраивается при повороте, всё за пределами квадрата уезжает. (16.12.2026)
18. **Подписи сторон света и прочее, что считается от угла, не размещать при запуске
    с «круглым» углом** (0, 90, 180, 270): раньше это давало пустое значение.
    После правки чисел от 16.12.2026 безопасно, но проверять стоит.

## Выражения и числа

19. **Скобки внутри вызова функции теперь работают** (правка 15.12.2026). До неё
    `$math.truncate(#a+#b*(#c-30))` обрывалось на первой закрывающей скобке.
20. **Счётчик инициализировать до первого `#n=#n+1`**, иначе «operand is not digit!».
21. **Сравнение строк через `<` и `<=` не работает** так, как ожидается: для нечисловых
    значений возвращается «не равно». Даты сравнивать через `$date.compare` или `$datetime`.

## Имена

22. **Команда не должна начинаться так же, как блок.** `dial` совпал с сокращением
    `DIALOG` и был недоступен, пока не поправили `blocks.def` и разбор. Любое имя
    с `Prefix` в `blocks.def` отбирает у языка все слова с этим началом. (16.12.2026)
23. **Действие, имя которого начинается на `fil`, попадает в обработчик `file`.**
24. **Имена с `g_` в любом месте становятся глобальными.**

## Порядок работы

25. **Новый пример запускать до того, как он попадёт в каталог.** Сначала Windows
    (там отрабатывает валидатор), потом Android.
26. **Правка интерпретатора — в обе версии сразу.** `Config.cs` у Windows и Android
    разные файлы; `Functions.cs`, `opz.cs` и `BaselScript.Core` общие.
27. **Файлы `*.def` на Android перезаписываются из `Assets` при каждом запуске.**
    Править в проекте и пересобирать; правка на телефоне не переживёт перезапуск. (16.12.2026)

## Экраны и файлы (16.12.2026)

28. **LIST без прочитанной таблицы — это обрыв**, а не пустой экран: «The table in the
    file is empty». Если записей нет, показывать FORM, а не список.
29. **`show_pdf` и подобные склеивают `dir` и `file`.** В `file` только имя; полный путь
    из `#_pdf_file` даёт папку дважды.
30. **`tile=title` есть в LIST, MENU и DIALOG, но не в FORM.** В форме — `tile=text`.
31. **Картинка в списке — `tile=item typ=image dir=…`**, в форме — `tile=image text=ИМЯ
    directory=МАПКА` плюс `#_scaling_mode=proportional`. Имя файла всегда в `text=`.
32. **Папка создаётся так:** `create subdirectory=ИМЯ directory=РОДИТЕЛЬ`. `#_error=1`
    означает в том числе «уже существует» — это не ошибка.
33. **Синтаксис брать из `BASELSCRIPT_REFERENCE.md`**, а не из головы. Справочник собран
    из 329 рабочих скриптов; у каждой команды указано, в каком примере она встречается.
    Команды, помеченные там `(?)`, не подтверждены ни одним старым примером.

## Тексты на разных языках (21.12.2026)

34. **Тексты скрипта на нескольких языках — только в блоке `TEXTS ... END`**, ключ становится
    переменной (`t_won` → `#t_won`). Не писать ветки `if #config_language == ...` с текстами.
    Общие слова не переводить, а ссылаться: `t_save @|_save`. Файлов `_dictionary`, `_mydictionary`
    и поля `#config_texts` больше нет. Подробно: L_DICTIONARY.md.

## Значения внутри текста (25.12.2026)

35. **Значение вставлять прямо в текст: `"счёт #(score) из #(total)"`**, а не склеивать через
    `$concat`. То же для имён плиток: `id="t#(k)"`,
    для слов словаря: `"#(@|_result): #(n)"` и для знаков: `#(~quotes)` (с 26.12.2026). Не работает в условиях и в `call sec=`.
    Подробно: I_FUNCTIONS.md.

## Короткая запись (26.12.2026)

36. **Писать коротко: одинаковые блоки не повторять.** Три и больше похожих блока = данные в `array`
    и цикл `for`, который вызывает одну секцию:
    `array name=#tick[4] value=(15,30,60,75)`, `for #k=0 step=1 to=4 sec=place_tick` (`#k` от 0 до 3,
    значение `to=` не достигается), в секции `#ang=#tick[#k]` и имя плитки `id="t#(k)"`.
    Одинаковые свойства выносить: `draw tile=property s=46 c=#FFFFFF`, затем `draw tile=text ...` без них.
    `property` действует на **все** следующие команды `draw`: толщину после толстых линий вернуть
    (`draw tile=property s_w=2`), иначе толстыми станут и рамки кнопок; `fill=0` превращает текст в контур.
    То, что указано в самой команде, сильнее. Каждую секцию цикла снабдить комментарием.
    Образец: `07_8_compass`, `07_20_where_is_my_car`. [запуск, Android]

37. **Секция цикла стоит в файле НИЖЕ самого цикла** (`for`, в той же сцене). Стоит выше - тело не
    выполняется ни разу, ошибки нет. [запуск, Windows и Android]
38. **Несколько кнопок - одна секция.** Кнопкам дать имена `b0`, `b1`, ... и общую `sec=answer`; в секции
    `#nr=$substr(#_selected_name,1)`. Для пункта MENU: `#_selected_index` - номер пункта с 0
    (`tile=title` не считается), `#_selected_text` - его текст. Значение взять из массива в том же
    порядке: `#mode=#modes[#_selected_index]`. Образцы: `09_1_flags`, `MID_list`. [запуск, Windows и Android]
39. **Имена в цикле - `"p#(index)"`**, не `"p" + #index`: на Android все элементы получают одно имя, и
    на экране остаётся только последний. Образец: `05_21_draw_chart_points`. [запуск, Android]
40. **Массивы.** Запятая делит элементы в `value=(...)` даже внутри кавычек; текст с запятой присвоить
    отдельно: `#t[0]="a, b"`. Перед `$array.get_first_index` проверить `$array.contains(...) == 1`.
    `@|_key` внутри массива не переводится - взять `$get_message`. [запуск]
41. **Счёт с условием по переменной:** `SQL_SELECT COUNT(*) FROM t WHERE a=#v OUTPUT(#n)`;
    `SQL_SELECT_COUNT ... WHERE(a=#v)` даёт ошибку. [запуск, Windows]
42. **`#_current_date_time` - всегда текущий момент** (`yyyy-MM-dd HH:mm:ss`), вызывать `$date()` заранее не
    нужно. Исключение: после `$date(2026,12,31)` в ней эта дата, до следующего `$date()`. В программах до
    26.12.2026 переменная пуста, пока не вызвана `$date()`; скрипт, который должен работать и там, берёт
    `#now=$date("yyyy-MM-dd HH:mm")`. [запуск, Windows]
43. **Имя элемента (`id=`) начинается с буквы:** `id=10` на Windows даёт ошибку, `id=m10` работает; число -
    `$replace(#_selected_name,"m","")`. [запуск, Windows]
44. **Переменная, имя которой собрано из частей:** `#n=$concat("#","t_ev_",#k)`, затем
    `#label=$value($value(#n))`. Один `$value` возвращает только имя. [запуск, Windows и Android]
45. **У `SQL_SELECT` должен быть `FROM`**; без него ошибка «Not a SELECT statement». Два момента времени
    сравнивать как числа: `$date_format(#at,"yyyy-MM-dd HH:mm","yyyyMMddHHmm")`. [запуск, Windows]
46. **Напоминание с выбором «за сколько».** Образец: `REMINDER_INTERVALS_ANDROID`.
    - `mode=exact`: сигнал приходит в ту же секунду, `inexact` может опоздать. [запуск, Android]
    - Разрешение (`notification_permission kind=notifications`) спросить до формы, а не перед самой постановкой.
    - Имя задания из события и интервала (`ev5_3`): повторное сохранение заменяет, снятая галочка - `notification_cancel`.
    - Статус `invalid` - время прошло; у повторяемого события взять следующий день и попробовать снова.
    - Нажатие на уведомление запускает скрипт с `#_notification_id`; скопировать её первой строкой `init` и
      показать «Готово / напомнить ещё раз через ...». [запуск, Android]
    - После нажатия на уведомление возвращаться некуда: `call script=back` откроет пустое главное меню. Кнопка «<»
      вызывает конкретный скрипт, например `call script=_examples_list`. [запуск, Android]
    - Если скрипт только сохраняет выбор и ничего не ставит, об этом должно быть написано на экране.
47. **Экран - для пользователя, а не для автора.** Не показывать JSON, слова SQLite и CSV, счётчики строк,
    `x 1`, черту из дефисов между записями LIST (список рисует линию сам).
48. **Двигать и менять элемент одной командой `set`.** [запуск, Windows и Android, 26.12.2026]
    - `set id=ball x1=#x y1=#y c=#color` вместо нескольких `$draw.set_x1`, `$draw.set_y1`, `$draw.set_color`: короче и быстрее. Имя из частей: `set id="t#(k)" ...`. Имя из переменной: `set id=#j` или `set id="#(j)"` (в версиях до 26.12.2026 только с кавычками).
    - В `set` можно складывать и умножать переменные: `x1=#cx+#sn*(#r-30)`. Функция внутри формулы тоже допустима, в `set` и в `draw tile=`: `x1=#cx+$math.sin(#a)*#r`. Если значение нужно несколько раз, посчитать его один раз отдельной строкой.
    - Жирный текст в `draw` пишется `sty=bold`. `weight=bold` на Android читается как ширина и убирает весь рисунок.
49. **Последний элемент.** Значение `to=` не достигается: для массива из n элементов `from 0 ... to=#n`, а не `to=#n-1`. `#last=#n-1` требует `to=#last+1`. [запуск, Windows]
50. **Проверка ввода одним условием:** `if $is_number(#x) != 1 || #x < 1 || #x > 100`. Текст вместо числа ошибки не вызывает. [запуск, Windows]
51. **Текст из массива - данные.** `#t=#s_text_array[#i]` берёт текст как есть, плюсы, минусы и `$` в нём не вычисляются (в версиях до 26.12.2026 вычислялись, там текст выводить напрямую: `text=#s_text_array[#i]`). Числа остаются числами. [запуск, Windows и Android]
52. **Рисунок и диаграмма без молчаливых ошибок.** Фигура `draw tile=...` без `id=` рисуется (с 26.12.2026, раньше молча пропадала). `id=` нужен, если фигуру потом меняют: `draw tile=circle id=ball ..`, затем `set id=ball x1=..`. Имя в `set` должно точно совпадать, большие и маленькие буквы различаются: неизвестное имя валидатор показывает как ошибку `No element has the name ...` (кроме скриптов, где имена собираются на ходу или есть `CHART_`). Массивы для `CHART_BIND` называть с окончанием `_array`: `array name=#steps_array[5] value=(..)`, `CHART_BIND values=(#steps_array) labels=#days_array`. Имя формы одно на весь скрипт: в двух сценах нельзя дважды `FORM 1`. Нажатие на круг: `draw tile=circle id=ball .. sec=hit` (на Android работает с 26.12.2026). [запуск, Windows и Android]


=== ФАЙЛ BASELSCRIPT_REFERENCE.md ===

# BaselScript - Befehlsreferenz aus den Beispielen

Gezogen aus 329 Skripten der Mappe `script`. Jede Zeile hier steht so in einem Skript, das
laeuft - nichts davon ist aus dem Gedaechtnis geschrieben.

**Wozu.** Nicht zum Lesen von vorn, sondern zum Nachschlagen VOR dem Schreiben. Die
Parameternamen folgen keiner durchgehenden Logik: es heisst `create subdirectory= directory=`,
nicht `create_directory dir=`, und `file id= record= dir=`, nicht `file name=`. Raten kostet
jedes Mal einen Build.

Die Zahl sagt, wie oft etwas vorkommt. Mit **(?)** markiert ist, was nur in neu
geschriebenen Skripten steht und von keinem alten Beispiel bestaetigt wird.

## Vier Regeln, die heute Geld gekostet haben

1. Eine LIST ohne gelesene Tabelle ist ein Abbruch, kein leerer Bildschirm. Gibt es keine
   Saetze, muss statt der Liste eine FORM kommen.
2. `show_pdf` und Verwandte kleben `dir` und `file` aneinander. In `file` gehoert nur der
   Name, nie ein ganzer Pfad - sonst steht die Mappe doppelt davor.
3. `tile=title` gibt es in LIST, MENU und DIALOG, aber nicht in einer FORM. Dort `tile=text`.
4. Ein Bild in einer Liste ist `tile=item typ=image`, in einer Form `tile=image text=NAME
   directory=MAPPE`. Der Dateiname steht in `text=`, nicht in einem `file=`.

## Texte in mehreren Sprachen: TEXTS

Seit den App-Versionen vom 19.12.2026 (Windows und Android). Jedes Skript mit Texten in
mehreren Sprachen nimmt TEXTS, nie `if #config_language == ...` und nie Sprach-Sektionen, die nur
Texte setzen. Ausfuehrlich: `semantics/02_structure.md`, Abschnitt 21. Beispiele: `TEXTS_TEST.script`,
`words.script`, `07_11_compass_my_places.script`.

```baselscript
TEXTS
    t_title   ENG="My places"  GER="Meine Orte"  RUS="Мои места"  ESP="Mis lugares"
    t_hint    ENG="Touch a place"
              GER="Tippe auf einen Ort"
    t_save    @|_save
END
```

- Eine Zeile je Schluessel: `schluessel LANG="text" ...`; eine Zeile, die mit `LANG="..."`
  beginnt, setzt den Schluessel darueber fort. Text in doppelten Anfuehrungszeichen, ohne `"` darin.
- Beim Laden wird jeder Schluessel eine Variable: `t_title` -> `#t_title` (`text=#t_title`,
  `message`, `$concat`, `if`). Werte nicht selbst zuweisen; Praefix `t_` nehmen.
- Sprache: `#config_language`; fehlt sie in einer Zeile, gilt ENG, dann die erste Sprache der Zeile.
  `TEXTS language=#var` oder `TEXTS language=GER` legt sie fest.
- `schluessel @|_key` holt den Text aus den Texten der App (`system/texts/texts_XXX`); gleiche
  Schreibweise wie `@key` in Skripten. Gemeinsame Woerter (save, cancel, back) immer so, nicht
  selbst uebersetzen. Ein unbekannter Schluessel ist ein Fehler.
- Der Block steht am besten vor der ersten SCENE und endet mit `END`. Mehrere Bloecke sind erlaubt.
- `_dictionary`, `_mydictionary` und `#config_texts` gibt es nicht mehr; nie erzeugen.
## Befehle

### algorithm - 2x

    ALGORITHM OVERVIEW:
      -- 05_04_draw_chart_lines, Zeile 7
    ALGORITHM OVERVIEW:
      -- 05_21_draw_chart_points, Zeile 4

### array - 61x

`value=` `id=` `name=`

    array id=#a1[5] value=(option 1,option 2,option 3,option 4,#a)
      -- 000_template_menu_from_array, Zeile 8
    array id=#dt[16]
      -- 05_21_draw_chart_points, Zeile 54

### backup_create - 3x

`file=`

    backup_create file=save_as_test
      -- SAVE_AS_TEST, Zeile 25
    backup_create file=auto
      -- _backup, Zeile 30

### backup_restore - 2x

`file=` `dir=`

    backup_restore file=#_SELECTED_FILE dir=#_SELECTED_DIRECTORY
      -- SAVE_AS_TEST, Zeile 51
    backup_restore file=#_SELECTED_FILE dir=#_SELECTED_DIRECTORY
      -- _backup, Zeile 58

### brightness - 3x

`level=`

    brightness level=auto
      -- 43_1_device_tools, Zeile 153
    brightness level=30
      -- 43_1_device_tools, Zeile 274

### calendar_add - 3x

`title=` `start=` `duration=` `note=`

    calendar_add title="BaselScript test" start=#st duration=60 note="made by a BaselScript script"
      -- 43_3_calendar, Zeile 85
    calendar_add title="New event" start=#st
      -- 43_4_my_meetings, Zeile 70

### calendar_list - 4x

`days=` `sec=`

    calendar_list days=1 sec=show
      -- 43_4_my_meetings, Zeile 28
    calendar_list days=7 sec=show
      -- 43_4_my_meetings, Zeile 33

### calendar_open - 3x

    calendar_open
      -- 43_3_calendar, Zeile 97
    calendar_open
      -- 43_4_my_meetings, Zeile 79

### call - 1963x

`scene=` `section=` `script=` `scr=` `sec=` `menu=` `dialog=` `list=` `fn=` `google=` `site=` `lat=` `lng=` `dir=`

    call dialog=dia
      -- 000_template_dialog_buttons, Zeile 13
    call script=back
      -- 000_template_dialog_buttons, Zeile 42

### case - 30x

    case 1
  -- 41_4_unit_converter, Zeile 31
    case 2
  -- 41_4_unit_converter, Zeile 35

### chart_begin - 18x

`type=` `bg=`

    CHART_BEGIN type=bars  bg=#efefef
      -- BARS2, Zeile 76
    CHART_BEGIN type=bars bg=#efefef
      -- BARS2, Zeile 108

### chart_bind - 6x

`x=` `y=` `values=` `labels=` `colors=`

    CHART_BIND values=(#values_array) labels=#labels_array colors=#colors_array
      -- DONUT2, Zeile 72
    CHART_BIND x=#date y=(#columnA:Apples,#columnB:Bananas,#columnC:Oranges)
      -- DOT2, Zeile 89

### chart_draw - 18x

`legend_percent=`

    CHART_DRAW
      -- BARS2, Zeile 88
    CHART_DRAW
      -- BARS2, Zeile 167

### chart_from_file - 3x

`file=`

    CHART_FROM_FILE file=APPDIR/files/examples/example_chart3 \
      -- DOT2, Zeile 83
    CHART_FROM_FILE file=APPDIR/files/examples/example_chart3 \
      -- DOT2, Zeile 157

### chart_labels_from_array - 4x

    CHART_LABELS_FROM_ARRAY #labels_array=("Value N1","Value N2","Value N3","Value N4","Value N5","Value
      -- DONUT2, Zeile 56
    CHART_LABELS_FROM_ARRAY #labels_array=("Value N1","Value N2","Value N3","Value N4","Value N5","Value
      -- DONUT2, Zeile 110

### chart_set - 173x

`title=` `subtitle=` `y_title=` `category_axis=` `x_title=` `values_draw=` `colors=` `legend=` `style_legend_title=` `style_legend_items=` `x_cat_step=` `style_title=` `values_color=` `values_font=`

    CHART_SET title="Daily Values"
      -- BARS2, Zeile 50
    CHART_SET subtitle="Single series (short)"
      -- BARS2, Zeile 52

### chart_values_from_array - 4x

    CHART_VALUES_FROM_ARRAY #values_array=(100,160,110,180,120,50)
      -- DONUT2, Zeile 66
    CHART_VALUES_FROM_ARRAY #values_array=(100,160,110,180,120,50)
      -- DONUT2, Zeile 142

### chart_values_from_file - 11x

`file=` `record=` `header=`

    CHART_VALUES_FROM_FILE file=#file_name  record=(#date:"DATE (dd.mm)",#value:"VALUE (kg)") header=yes
      -- BARS2, Zeile 55
    CHART_VALUES_FROM_FILE file=#file_name       record=(#date:"DATE (dd.mm)",#value:"VALUE (kg)") heade
      -- BARS2, Zeile 119

### check_script - 1x

`file=` `dir=`

    check_script file=#file dir=APPDIR/MYDATA/temp
      -- _import_check, Zeile 8

### clear - 78x

`canvas=` `form=` `hash_array=` `menu=` `list_view=`

    clear canvas=1
      -- 05_01_draw_image, Zeile 13
    clear canvas=1
      -- 05_02_draw_lines_and_points, Zeile 6

### clipboard - 9x

`text=`

    clipboard set text=#pw
      -- 41_3_password_generator, Zeile 117
    clipboard set text=bs_test_123
      -- 43_1_device_tools, Zeile 106

### clipboard_set - 5x

`value=`

    CLIPBOARD_SET value=#prompt
      -- ASSISTANT_BRIEF, Zeile 192
    CLIPBOARD_SET value=#prompt
      -- ASSISTANT_BRIEF, Zeile 205

### console_run - 1x

`line=` `to=` `history=`

    console_run line=#console_line to=#console_answer history=#console_hist
      -- _console, Zeile 65

### const - 15x

    const #sort_vorid= order by (#first_name) DESC
      -- 02_0_work_with_person, Zeile 7
    const #sort_street= order by (#street)
      -- 02_0_work_with_person, Zeile 8

### contacts_list - 2x

`limit=` `sec=` `query=` `onerror_section=`

    contacts_list limit=5 sec=got_contacts
      -- 43_8_file_photo_contacts, Zeile 130

### copy - 40x

`file=` `to_file=` `from_directory=` `to_directory=` `from_dir=` `to_dir=` `from_file=` `hash_array=` `key_to=` `value_to=`

    copy file=#file_name from_dir=APPDIR/script ~
      -- 14_12_change_content, Zeile 83
    copy file=#name_temp    to_file=#name_file
      -- 14_12_change_content, Zeile 123

### copy_array - 1x

`from=` `to=`

    copy_array from=#yy_array to=#yyy_array
      -- 05_04_draw_chart_lines, Zeile 40

### create - 111x

`tile=` `text=` `y=` `x=` `w=` `form=` `id=` `h=` `s=` `n=` `c=` `act=` `sec=` `bg=`

    create subdirectory=#sub directory=APPDIR/files
      -- 03_1_create_directory, Zeile 20
    create form=1
      -- 06_10_create_tile, Zeile 21

### create_pdf  **(?)** - 2x

`file=` `dir=` `title=` `text=` `size=`

    (nur in neuen Skripten, kein altes Beispiel)

### crypto_decrypt - 12x

`value=` `key=`

    CRYPTO_DECRYPT \
      -- MID, Zeile 197
    CRYPTO_DECRYPT value=#selected_title_cipher key=#_mid_master_password OUTPUT(#edit_title)
      -- MID_editor, Zeile 216

### crypto_encrypt - 8x

`value=` `key=`

    CRYPTO_ENCRYPT \
      -- MID, Zeile 141
    CRYPTO_ENCRYPT value=#edit_title key=#_mid_master_password OUTPUT(#enc_title)
      -- MID_editor, Zeile 523

### crypto_filter_csv - 1x

`input=` `output=`

    CRYPTO_FILTER_CSV input=MID_TEMP.csv output=MID_RESULT.csv \
      -- MID_list, Zeile 58

### crypto_rekey_database - 2x

`database=` `table=` `id=`

    CRYPTO_REKEY_DATABASE database="MID" table="entries" id="id" \
      -- MID_support, Zeile 560
    CRYPTO_REKEY_DATABASE database="MID" table="system_data" id="id" \
      -- MID_support, Zeile 575

### db_backup - 4x

`database=` `file=` `dir=`

    db_backup database="MID" file=#migration_backup_file dir=#_directory_files
      -- MID_support, Zeile 247
    db_backup database="MID" file=#backup_file dir=#_directory_files
      -- MID_support, Zeile 404

### db_restore - 3x

`database=` `file=`

    db_restore database="MID" file=#migration_backup_path \
      -- MID_support, Zeile 374
    db_restore database="MID" file=#mid_restore_file \
      -- MID_support, Zeile 451

### db_use - 38x

    db_use "REMEX"
      -- 37_reminder_examples, Zeile 19
    db_use "REMTEST"
      -- 37_reminder_sql, Zeile 14

### debug - 28x

`crash=`

    debug #_http_status #_http_ok
      -- 04_10_http_post, Zeile 123
    debug #_http_status #_http_error
      -- 04_10_http_post, Zeile 150

### default - 8x

    default
  -- 41_4_unit_converter, Zeile 52
    default
      -- 13_4_capitals_quiz, Zeile 92

### delete - 38x

`file=` `dir=` `record=` `directory=` `subdir=` `sec=`

    delete record= selected file =example_person dir = APPDIR/files/examples
      -- 02_0_work_with_person, Zeile 225
    delete subdir =#sub dir = APPDIR/files
      -- 03_2_delete_directory, Zeile 19

### delete_records - 1x

`file=` `sec=`

    delete_records file=_tables_fields  sec=delete_condition
      -- _tables, Zeile 67

### device_has - 14x

    device_has flashlight
      -- 43_1_device_tools, Zeile 173
    device_has all
      -- 43_1_device_tools, Zeile 217

### dial  **(?)** - 1x

`number=`

    (nur in neuen Skripten, kein altes Beispiel)

### dir_list - 1x

`dir=` `to_file=` `to_dir=` `mode=`

    dir_list dir=#dir  to_file=camera_list to_dir=APPDIR/MYDATA/temp  mode=only_files
      -- 03_7_list_icons, Zeile 10

### directory_list - 11x

`target_file=` `dir=` `mode=` `target_dir=` `directory=`

    directory_list dir=APPDIR/MYDATA/script target_file=list
      -- 000_template_list_from_directory, Zeile 12
    directory_list dir =#DIR target_file=list
      -- 03_10_directory_list, Zeile 16

### download - 12x

`url=` `sec=` `string=` `method=` `timeout=` `error_sec=` `body=` `file=` `directory=` `headers=` `dir=` `script=`

    download url=#url method=post body=#payload string=#reply timeout=20 sec=http_done error_sec=http_er
      -- 04_10_http_post, Zeile 44
    download url=#url method=post body=#payload headers=#headers string=#reply timeout=20 sec=http_done 
      -- 04_10_http_post, Zeile 57

### draw - 1021x

`tile=` `y1=` `id=` `x1=` `c=` `form=` `text=` `s=` `x2=` `y2=` `fill=` `canvas=` `s_w=` `sw=`

    draw form=1
      -- 02_0_work_with_person, Zeile 12
    draw form=2
      -- 02_0_work_with_person, Zeile 258

### elseif - 2x

    elseif #_save_error != cancelled
      -- _backup, Zeile 49
    elseif #direction == right
      -- cannonball2, Zeile 102

### endswitch - 10x

    endswitch
  -- 41_4_unit_converter, Zeile 57
    endswitch
      -- 13_4_capitals_quiz, Zeile 95

### fields - 15x

`status=` `place_name=` `category_name=` `place_id=` `entry_type=` `subtype=` `title_cipher=` `username_cipher=` `password_cipher=` `url_cipher=` `address_cipher=` `note_cipher=` `updated_at=`

    FIELDS(category_name=#category_edit_name) \
      -- EXPENSA_categories, Zeile 196
    FIELDS(category_name=#category_edit_name) \
      -- EXPENSA_categories, Zeile 200

### file - 176x

`record=` `id=` `dir=` `directory=` `name=` `rec=` `nam=`

    file id=example_person record=(#last_name,#first_name,#city,#street,#birthday)
      -- 000_template_list, Zeile 9
    file id=list record=(#file_name,#file_extention, #file_length,#file_date) dir=APPDIR/files
      -- 000_template_list_from_directory, Zeile 9

### fill - 1x

`array=` `file=` `dir=` `fieldir=`

    fill array=#list2   file=example_intervals  dir=APPDIR/files/examples  fieldir=#text
      -- 08_7_tile_spinner, Zeile 19

### flashlight - 10x

    flashlight on
      -- 43_1_device_tools, Zeile 179
    flashlight off
      -- 43_1_device_tools, Zeile 198

### for - 64x

`step=` `to=` `sec=` `section=`

    for #i=0 step=1 to=#_count_of_records sec=loop
      -- 05_03_draw_chart, Zeile 76
    for #index=0 step=1 to=#_count_of_records sec=mastab
      -- 05_04_draw_chart_lines, Zeile 42

### foreach - 3x

`sec=`

    foreach #line in #ev_line[] sec=add_line
      -- 43_4_my_meetings, Zeile 56
    foreach #line in #ev_line[] sec=fill_row
      -- 43_6_my_day, Zeile 107

### from - 22x

`status=`

    FROM expenses \
      -- EXPENSA_analysis, Zeile 66
    FROM expenses WHERE status = 'active' \
      -- EXPENSA_analysis, Zeile 87

### function - 7x

    FUNCTION fact(#n)
      -- 34_functions, Zeile 42
    FUNCTION square(#x)
      -- 34_functions, Zeile 52

### get - 2x

`record=` `file=`

    get record=#index  file=example_result
      -- 14_6_get_record, Zeile 23
    get record=#index  file=example_result
      -- 14_6_get_record, Zeile 60

### get_battery - 4x

`to=` `charging=`

    get_battery to=#bat charging=#ch
      -- 43_11_text_demo, Zeile 6
    get_battery
      -- 43_1_device_tools, Zeile 48

### get_location - 4x

`sec=` `timeout=`

    get_location sec=got_fix timeout=30 follow=1
      -- 07_11_compass_my_places, Zeile 215
    get_location sec=map timeout=30
      -- 07_7_show_my_place, Zeile 12

### get_network - 4x

    get_network
      -- 43_1_device_tools, Zeile 67
    get_network
      -- 43_1_device_tools, Zeile 239

### get_sensor - 12x

`type=` `sec=`

    get_sensor type=accelerometer sec=q_acc_done
      -- 43_2_device_sensors, Zeile 55
    get_sensor type=gyroscope sec=q_gyro_done
      -- 43_2_device_sensors, Zeile 80

### group - 5x

    GROUP BY category_name ORDER BY category_name ASC \
      -- EXPENSA_analysis, Zeile 88
    GROUP BY place_name \
      -- EXPENSA_analysis, Zeile 102

### http_get - 6x

`url=` `onerror_section=` `timeout=` `sec=` `header=`

    http_get url=#addr header="User-Agent: curl/8.0" timeout=15 sec=got_weather onerror_section=failed
      -- 04_8_weather_by_city, Zeile 99
    http_get url=abc onerror_section=failed1
      -- 17_14_test_onerror, Zeile 33

### include - 6x

    INCLUDE my_functions
      -- 34_functions, Zeile 5
    INCLUDE chart_styles
      -- DOT2, Zeile 28

### local - 2x

    local #m
      -- 34_functions, Zeile 46
    local #r
      -- my_functions, Zeile 6

### log - 7x

    log "#L="+#y2
      -- 05_07_draw_pendel, Zeile 20
    log #ddx+" "+#ddy
      -- 05_17_moving_circles, Zeile 39

### merge - 1x

`f1=` `f2=` `f3=`

    merge f1=example_cars  f2=example_cars f3=merge_cars
      -- 14_9_merge_files, Zeile 12

### message - 447x

`index=` `count=` `before=` `value=` `lat=` `lon=` `accuracy=` `records=` `berechnen=` `themes=` `notes=`

    message "button1"
      -- 000_template_dialog_buttons, Zeile 30
    message "button2"
      -- 000_template_dialog_buttons, Zeile 35

### message_long - 24x

`inexact=` `exact=` `count=` `ages=` `users=`

    message_long "directory #(sub) was deleted"
      -- 03_2_delete_directory, Zeile 21
    message_long "error->  directory #(sub) not exist or the paramers are bad"
      -- 03_2_delete_directory, Zeile 23

### music - 7x

`mode=` `volume=` `file=` `dir=` `position=`

    music mode=start file=#music dir = #_directory_music_examples
      -- 15_0_play_music, Zeile 41
    music volume=#volume
      -- 15_0_play_music, Zeile 44

### note - 2x

    Note: Vertical offset and Y-step spacing are customizable.
      -- 05_04_draw_chart_lines, Zeile 17
    note LIKE '%' || #filter_text_query || '%' OR \
      -- EXPENSA_filters, Zeile 246

### notification - 4x

`number=` `title=` `text=` `script=` `sound=` `vib=` `flag=`

    notification number=1 title= "mainmenu"     text="press to jump"    script=_mainmenu   vib=1 sound=o
      -- 19_0_notification, Zeile 10
    notification number=2 title= "setting"      text="press to jump"    script=_setting_menu flag=nocanc
      -- 19_0_notification, Zeile 11

### notification_cancel - 18x

`id=`

    notification_cancel id=test_1
      -- 36_reminder, Zeile 43
    notification_cancel id=test_rep
      -- 36_reminder_repeat, Zeile 55

### notification_permission - 4x

`kind=`

    notification_permission kind=notifications
      -- MED_REMINDER, Zeile 153
    notification_permission kind=notifications
      -- REGULAR_REMINDER, Zeile 223

### notification_refresh - 3x

`mode=`

    notification_refresh
      -- 37_reminder_examples, Zeile 174
    notification_refresh
      -- 37_reminder_sql, Zeile 103

### notification_schedule - 20x

`id=` `at=` `title=` `text=` `mode=` `repeat=` `db=` `sql=` `skip_empty=` `paid=`

    notification_schedule id=test_1 at=#at title="BaselScript" text="Test reminder" mode=inexact
      -- 36_reminder, Zeile 28
    notification_schedule id=test_rep at=#at title="BaselScript" text="Repeat test (daily)" mode=inexact
      -- 36_reminder_repeat, Zeile 28

### order - 10x

    ORDER BY place_name ASC \
      -- EXPENSA_analysis, Zeile 103
    ORDER BY amount DESC LIMIT 20 \
      -- EXPENSA_analysis, Zeile 116

### output - 28x

    OUTPUT(#_directory_files,AN_TOTAL.csv)
      -- EXPENSA_analysis, Zeile 68
    OUTPUT(#_directory_files,AN_CATEGORY.csv)
      -- EXPENSA_analysis, Zeile 89

### pick_date - 1x

`sec=`

    pick_date sec=dp_got
      -- _date_pick, Zeile 22

### pick_file - 1x

`type=` `sec=`

    pick_file type=any sec=got_file
      -- 43_8_file_photo_contacts, Zeile 91

### pick_time - 3x

`time=` `sec=`

    pick_time time=#cal_time sec=got_time
      -- 43_3_calendar, Zeile 62

### preformat - 1x

`script=` `from_directory=` `output=` `directory=`

    preformat script= #selected_script from_directory=#selected_directory output=temp directory= APPDIR/
      -- _browse_script, Zeile 11

### print - 4x

    print option_2
      -- 08_10_tile_rect, Zeile 58
    print "selected "+#name
      -- 14_4_read_file, Zeile 102

### read - 151x

`file=` `dir=` `sort=` `directory=` `act=` `sec=` `to_string=` `header=` `script=` `delimiter=` `record=` `select_action=` `action=`

    read file=example_person dir = APPDIR/files/examples
      -- 000_template_list, Zeile 10
    read file= list act= filter
      -- 000_template_list_from_directory, Zeile 14

### reload - 4x

    reload _global
      -- _globals, Zeile 57
    reload _global
      -- _globals, Zeile 128

### remove - 1x

`array=` `index=`

    remove array=#arr index=#n
      -- 35_array_commands, Zeile 37

### reverse - 1x

`array=`

    reverse array=#arr
      -- 35_array_commands, Zeile 32

### rewrite - 20x

`from_f=` `from_d=` `section=` `to_f=` `to_d=` `to_file=` `file=` `sec=` `from_file=` `from_del=`

    rewrite file=#name_temp to_file=temp  sec=modi_record
      -- 14_12_change_content, Zeile 119
    rewrite from_file=example_person to_file=person2  section=skip_record
      -- 14_20_restructuring, Zeile 44

### run - 14x

`from=` `to=` `program=` `parameter=`

    run from=#function to=#result
      -- 17_1_test_function_math, Zeile 78
    run from=#function to=#result
      -- 17_1_test_function_math, Zeile 110

### save - 51x

`file=` `dir=` `directory=` `mode=` `encrypting=` `script=` `from_string=` `record=` `del=` `records=` `d=`

    save file=cities dir = APPDIR/files/examples
      -- 14_11_encrypting_files, Zeile 71
    save file=cities dir = APPDIR/files/examples encrypting= yes
      -- 14_11_encrypting_files, Zeile 84

### save_as - 3x

`file=` `dir=` `name=`

    save_as file=#_backup_file dir=APPDIR/MYDATA/backup
      -- SAVE_AS_TEST, Zeile 31
    save_as file=example_person dir=APPDIR/files/examples name=people_copy
      -- SAVE_AS_TEST, Zeile 37

### save_text - 1x

`file=` `dir=` `text=`

    save_text file=#file dir=APPDIR/MYDATA/temp text=#_clipboard
      -- _import_paste, Zeile 45

### search - 1x

`cpntent1=` `content2=`

    search cpntent1=concate content2=+
      -- search, Zeile 4

### sec - 11x

    SEC back
      -- 14_20_restructuring, Zeile 21
    SEC concate_names
      -- 14_20_restructuring, Zeile 66

### select - 5x

`type=`

    SELECT SUBSTR(date,1,4) || '-' || SUBSTR(date,6,2) AS month, SUM(amount) AS total, 0 AS sort_order \
      -- EXPENSA_analysis, Zeile 129
    SELECT 'GESAMT' AS month, SUM(amount) AS total, 1 AS sort_order \
      -- EXPENSA_analysis, Zeile 132

### select_record - 1x

`fields=` `values=`

    select_record fields=(#typ,#fragment) values=(#_typ,#_fragment)
      -- _setting_parameters, Zeile 147

### set - 147x

`id=` `form=` `visible=` `tile=` `name=` `text=` `value=` `c=` `x1=` `hash_array=` `touch_and_move=` `bg=` `key=` `y1=`

    set c="black"   id=b1
      -- 05_09_draw_3balls, Zeile 30
    set c="gray"  id=b1
      -- 05_09_draw_3balls, Zeile 33

### share - 4x

`title=` `text=` `file=` `dir=`

    share text=#st_order title=#d_drug
      -- MED_STOCK, Zeile 299
    share text="Hello from BaselScript" title="BaselScript"
      -- SHARE_TEST, Zeile 20

### show_pdf  **(?)** - 2x

`file=` `dir=`

    (nur in neuen Skripten, kein altes Beispiel)

### sms  **(?)** - 1x

`number=` `text=`

    (nur in neuen Skripten, kein altes Beispiel)

### sort - 3x

`array=` `order=`

    sort array=#arr
      -- 35_array_commands, Zeile 20
    sort array=#arr order=desc
      -- 35_array_commands, Zeile 24

### sound - 5x

`mode=` `file=` `directory=` `dir=`

    sound mode=start file="chimes.wav" directory=APPDIR/MYDATA/sound
      -- 13_3_puzzle, Zeile 180
    sound mode=start  file= #_directory_sound_examples/#sound
      -- 16_0_play_sound, Zeile 217

### speak - 6x

`text=` `sec=` `lang=`

    speak text=#t sec=said
      -- 43_10_talking_clock, Zeile 39
    speak text=#t lang=de sec=said
      -- 43_10_talking_clock, Zeile 48

### split - 2x

`image=` `dimension=` `dir=` `string=` `delimiter=` `array=`

    split image=#image dimension="#(tiles_w)x#(tiles_h)" dir = #dir
      -- 13_3_puzzle, Zeile 69
    split string=#lat delimiter="," array=#list
      -- 25_4_transform_dictionary, Zeile 89

### sql_create_table - 38x

    SQL_CREATE_TABLE table(med_dose) fields(id:INTEGER_PRIMARY_KEY,dose:TEXT)
      -- 37_reminder_examples, Zeile 20
    SQL_CREATE_TABLE table(bills) fields(id:INTEGER_PRIMARY_KEY,paid:INTEGER)
      -- 37_reminder_examples, Zeile 21

### sql_delete - 23x

`id=` `person_id=` `drug_id=` `nid=` `entry_type=` `dose_time=` `termin_id=` `name=`

    SQL_DELETE table(med_dose)
      -- 37_reminder_examples, Zeile 102
    SQL_DELETE table(med_dose)
      -- 37_reminder_examples, Zeile 110

### sql_drop_table - 12x

    SQL_DROP_TABLE table(expenses)
      -- EXPENSA_support, Zeile 508
    SQL_DROP_TABLE table(places)
      -- EXPENSA_support, Zeile 527

### sql_ensure_column - 26x

    SQL_ENSURE_COLUMN table(med_dose) field(drug_id:INTEGER)
      -- MED_REMINDER, Zeile 139
    SQL_ENSURE_COLUMN table(med_log) field(drug_id:INTEGER)
      -- MED_REMINDER, Zeile 140

### sql_exist - 34x

`type=` `name=`

    SQL_EXIST expenses OUTPUT(#table_expenses_exists)
      -- EXPENSA, Zeile 47
    SQL_EXIST expenses OUTPUT(#expenses_table_exists)
      -- EXPENSA_list, Zeile 50

### sql_insert - 75x

    SQL_INSERT INTO intake_log(at,note) VALUES(#now,'taken')
      -- 37_reminder_examples, Zeile 87
    SQL_INSERT INTO intake_log(at,note) VALUES(#now,'skipped')
      -- 37_reminder_examples, Zeile 95

### sql_security_add_protected_script - 13x

`master=` `script=`

    SQL_SECURITY_ADD_PROTECTED_SCRIPT master="EXPENSA" script="EXPENSA" OUTPUT(#_protected_add_result)
      -- EXPENSA_support, Zeile 479
    SQL_SECURITY_ADD_PROTECTED_SCRIPT master="EXPENSA" script="EXPENSA_list" OUTPUT(#_protected_add_resu
      -- EXPENSA_support, Zeile 673

### sql_security_change_access_key - 1x

`old=` `new=`

    SQL_SECURITY_CHANGE_ACCESS_KEY old=#_old_access_key  new=#_new_access_key OUTPUT(#_security_result)
      -- EXPENSA_support, Zeile 164

### sql_security_disable_access_key - 1x

`key=`

    SQL_SECURITY_DISABLE_ACCESS_KEY key=#_old_access_key OUTPUT(#_security_result)
      -- EXPENSA_support, Zeile 195

### sql_security_init_protected_scripts - 2x

    SQL_SECURITY_INIT_PROTECTED_SCRIPTS OUTPUT(#_protected_init_result)
      -- EXPENSA_support, Zeile 477
    SQL_SECURITY_INIT_PROTECTED_SCRIPTS OUTPUT(#_protected_init_result)
      -- MID_support, Zeile 628

### sql_security_set_access_key - 1x

`key=`

    SQL_SECURITY_SET_ACCESS_KEY key=#_new_access_key OUTPUT(#_security_result)
      -- EXPENSA_support, Zeile 111

### sql_security_verify_access_key - 1x

`key=`

    SQL_SECURITY_VERIFY_ACCESS_KEY key=#_entered_access_key OUTPUT(#_access_ok)
      -- EXPENSA, Zeile 75

### sql_select - 131x

`id=` `person_id=` `drug_id=` `name=` `tablets=` `termin_id=` `type=`

    SQL_SELECT SUM(amount) \
      -- EXPENSA_analysis, Zeile 65
    SQL_SELECT category_name, SUM(amount) \
      -- EXPENSA_analysis, Zeile 86

### sql_select_count - 62x

`termin_id=` `minutes_before=` `id=`

    SQL_SELECT_COUNT TABLE(expenses) OUTPUT(#expenses_count)
      -- EXPENSA_support, Zeile 262
    SQL_SELECT_COUNT TABLE(categories) OUTPUT(#categories_count)
      -- EXPENSA_support, Zeile 280

### sql_update - 34x

`id=` `cur_person=` `name=` `drug_id=` `dose_time=` `tablets=` `status=` `person_id=` `stock_shared=` `stock=` `lead1=` `lead2=` `planned_on=` `enabled=`

    SQL_UPDATE table(categories) \
      -- EXPENSA_categories, Zeile 195
    SQL_UPDATE table(expenses) \
      -- EXPENSA_categories, Zeile 199

### start - 38x

`timer=` `interval=` `sec=` `act=` `notification=` `section=`

    start timer= 1 interval=14
      -- 05_07_draw_pendel, Zeile 33
    start timer= 1 interval=60
      -- 05_07_draw_pendel, Zeile 35

### start_compass - 4x

`sec=`

    start_compass sec=turn
      -- 07_11_compass_my_places, Zeile 285

### start_sensor - 4x

`type=` `sec=` `interval=` `force=`

    start_sensor type=shake sec=shaken force=2.2
      -- 43_2_device_sensors, Zeile 320
    start_sensor type=steps sec=step_show interval=1000
      -- 43_2_device_sensors, Zeile 335

### start_timer - 5x

`number=` `interval=` `sec=`

    start_timer number=1 interval=150 sec=timer1
      -- 05_24_moving_snake, Zeile 40
    start_timer number=1 interval=#ms sec=hide_row
      -- 13_5_color_memory, Zeile 108

### stop - 22x

`timer=`

    stop timer=2
      -- 05_14_draw_rotate, Zeile 50
    stop timer=1
      -- 05_19_draw_lights, Zeile 41

### stop_compass - 7x

    stop_compass
      -- 07_11_compass_my_places, Zeile 475
    stop_compass
      -- 07_11_compass_my_places, Zeile 483

### stop_location - 7x

    stop_location
      -- 07_11_compass_my_places, Zeile 476
    stop_location
      -- 07_11_compass_my_places, Zeile 484

### stop_sensor - 5x

`type=`

    stop_sensor
      -- 43_2_device_sensors, Zeile 349
    stop_sensor
      -- 43_2_device_sensors, Zeile 355

### stop_timer - 14x

`number=`

    stop_timer number=1
      -- 05_24_moving_snake, Zeile 136
    stop_timer number=1
      -- 13_5_color_memory, Zeile 82

### switch - 10x

switch #kind
  -- 41_4_unit_converter, Zeile 30
    switch #idx
      -- 13_4_capitals_quiz, Zeile 64

### take_photo - 3x

`sec=` `dir=` `onerror_section=`

    take_photo sec=got_photo
      -- 43_8_file_photo_contacts, Zeile 111

### this - 2x

    This script renders a line chart using values from the "example_chart" data file.
      -- 05_04_draw_chart_lines, Zeile 5
    This script draws a line chart with dynamically generated data points and adaptive scaling.
      -- 05_21_draw_chart_points, Zeile 2

### thumbnail - 4x

`i_dir=` `i_f=` `o_dir=` `o_f=` `w=` `h=`

    thumbnail i_dir=APPDIR/files/images/examples i_f=2.png o_dir=#_directory_thumbnails o_f=22_thumbnail
      -- 03_6_list_thumbnails, Zeile 7
    thumbnail i_dir=APPDIR/files/images/examples i_f=icon.png o_dir=#_directory_thumbnails o_f=icon_thum
      -- 03_6_list_thumbnails, Zeile 10

### timer - 5x

`number=` `sec=` `interval=` `act=`

    timer number =1  sec=ontimer1
      -- 05_07_draw_pendel, Zeile 13
    timer number=1 interval=2000 act=timer1
      -- 05_19_draw_lights, Zeile 18

### trace - 64x

`status=` `zeitzone=` `ort=` `err=` `result=` `time=` `count=` `exact=` `due=` `doses=` `id=` `autotest=` `cancel=` `inexact=`

    trace "#x="+#x
      -- 05_18_draw_spiral, Zeile 33
    trace "#y="+#y
      -- 05_18_draw_spiral, Zeile 37

### trace_asis - 3x

    trace_asis "#(FILE)=> #(text)"
      -- test_script_content, Zeile 101
    trace_asis "#(FILE)=> #(text)"
      -- test_script_content, Zeile 107

### unique - 1x

`array=`

    unique array=#arr
      -- 35_array_commands, Zeile 28

### update_current - 1x

`file=` `directory=`

    update_current file=#file directory=APPDIR/MYDATA/system
      -- _setting_parameters, Zeile 193

### update_current_record - 8x

`file=` `directory=` `dir=`

    update_current_record file= example_person dir = APPDIR/files/examples
      -- 02_0_work_with_person, Zeile 288
    update_current_record file=my_links
      -- 04_6_my_links, Zeile 111

### update_file - 2x

`id=` `act=` `sec=`

    update_file id=#file act=update
      -- _setting_parameters, Zeile 277
    update_file  id=_tables_fields sec=update
      -- _tables, Zeile 166

### update_record - 1x

`file=`

    update_record  file=example_person
      -- 14_10_edit, Zeile 78

### update_records - 1x

`file=` `sec=`

    update_records file=example_person sec=condition
      -- 14_15_update_records, Zeile 38

### values - 12x

    VALUES (#edit_status,#edit_place_id,#edit_place_name,\
      -- EXPENSA_editor, Zeile 405
    VALUES (#expense_status,#expense_place_id,#expense_place_name, \
      -- EXPENSA_support, Zeile 468

### where - 19x

`status=` `id=` `data_key=` `category_id=` `place_id=`

    WHERE status = 'active' \
      -- EXPENSA_analysis, Zeile 67
    WHERE status = 'active' \
      -- EXPENSA_analysis, Zeile 101

### write_record - 38x

`file=` `directory=` `dir=` `fields=` `encrypting=` `sec=`

    write_record file=example_person dir = APPDIR/files/examples
      -- 02_0_work_with_person, Zeile 286
    write_record file=my_links
      -- 04_6_my_links, Zeile 109

## Kacheln, nach Block

### im Block FORM

**tile=but** (2x) `y=` `w=` `text=` `id=` `sce=` `action=`

    tile=but  y= 440 id=#button_start w=600 text="Start" sce=2

**tile=button** (623x) `text=` `x=` `y=` `id=` `w=` `sec=` `h=` `bg=` `act=` `c=` `s=` `te=`

    tile=button id=b1   x= 10 y=90   text="All persons"       sec=select_all

**tile=checkbox** (12x) `id=` `y=` `text=` `act=` `x=` `w=` `h=` `s=` `c=`

    tile=checkbox id=cb1 y=300  text=checkbox act=cb1

**tile=image** (15x) `text=` `x=` `y=` `id=` `w=` `h=` `dir=` `g=` `directory=` `name=` `gravity=` `scale=`

    tile=image id=#image  text=#name dir=APPDIR/files/images/examples g=center_screen w=400  h=400

**tile=input** (198x) `y=` `id=` `text=` `x=` `w=` `h=` `multiline=` `sty=` `width=` `name=` `g=` `visible=`

    tile=input id=#last_name   y=60 text=#_last_name

**tile=prop** (25x) `w=` `x=` `s=` `g=` `y=` `h=` `sty=` `bg=` `c=` `act=` `sec=` `col=`

    tile=prop  g=center w=790  x=10

**tile=prop_add** (3x) `y=`

    tile=prop_add y=640

**tile=property** (167x) `w=` `x=` `s=` `g=` `h=` `c=` `sty=` `bg=` `y=` `sec=` `style=` `visible=`

    tile=property  w=550 h=90 s=35 g=center

**tile=property_add** (24x) `y=` `c=` `sty=` `bg=` `x=` `w=` `s=`

    tile=property_add x=360

**tile=radiobutton** (3x) `id=` `act=` `y=` `text=`

    tile=radiobutton id=rb1 act=rb1  y=160   text="classical"

**tile=rect** (63x) `x=` `y=` `bg=` `id=` `w=` `h=` `mode=` `c=` `g=` `sec=` `gr=`

    tile=rect id=square x=0 y=360 w=300 h=300 bg=black g=center mode=prop mode=prop

**tile=rectangle** (38x) `id=` `x=` `y=` `w=` `h=` `g=` `sec=` `mode=`

    tile=rectangle    id=square   y=170  w=280  h=280  g=center  sec=press_b_reaction mode=prop

**tile=seekbar** (3x) `id=` `x=` `y=` `w=` `max_pos=` `pos=` `sec=` `h=`

    tile=seekbar id=#sb1 x=10 y =590 w=760 h=200 max_pos=#volume_max pos= #volume    sec=volume

**tile=spinner** (2x) `id=` `sec=` `x=` `y=` `w=` `list=` `index=`

    tile=spinner id=#sp1 sec=act_sp1 x=10  y=100 w=300 list=#text_array index=#index

**tile=switch** (1x) `id=` `x=` `y=` `textoff=` `texton=` `sec=`

    tile=switch id=#sw1 x=100 y= 400 textoff= OFF texton=ON sec=act_sw1

**tile=text** (919x) `text=` `y=` `x=` `w=` `s=` `h=` `g=` `id=` `sty=` `c=` `color=` `width=`

    tile=text   y=  50 text=@|_last_name

**tile=togglebutton** (4x) `id=` `sec=` `y=` `w=` `textoff=` `texton=` `x=` `h=`

    tile=togglebutton id=#tb1 sec=tb1 x=110 y=480 w=200  textoff= "OFF" texton="ON"

**tile=video** (1x) `text=` `scale=` `dir=` `gravity=`

    tile=video text=puzzle4x4.mp4  scale=0.8 dir=#_directory_video gravity=center


### im Block LIST

**tile=but** (2x) `n=` `text=` `sec=` `s=` `w=` `script=`

    tile=but    n= but1   text="<" sec=back  s=45

**tile=button** (133x) `text=` `id=` `sec=` `w=` `act=` `typ=` `name=` `scene=` `s=` `action=` `section=` `width=`

    tile=button id=#button_x text =<  act=back

**tile=button1** (4x) `id=` `text=` `act=`

    tile=button1 id= back   text="<" act=back

**tile=button2** (4x) `id=` `text=` `act=`

    tile=button2 id= img    text="img only" act=only

**tile=file** (75x) `id=` `dir=` `name=` `n=`

    tile=file id=example_person

**tile=item** (186x) `text=` `id=` `c=` `row=` `sty=` `column=` `w=` `col=` `sec=` `section=` `h=` `color=`

    tile=item   id=#first_name sty=bold

**tile=property** (3x) `s=` `bg=`

    tile=property bg=trans

**tile=select** (62x) `sec=` `act=` `scene=` `action=` `typ=`

    tile=select act=select

**tile=title** (53x) `text=` `c=` `sty=` `bg=` `s=` `st=` `style=`

    tile=title text="List of scripts in #directory_script"


### im Block MENU

**tile=item** (643x) `text=` `sec=` `act=` `scr=` `c=` `scene=` `script=` `action=` `section=` `menu=` `dialog=` `id=`

    tile=item  text=#a1[]  sec=select

**tile=prop** (5x) `bg=` `h=` `columns=`

    tile=prop bg=transparent

**tile=property** (19x) `sty=` `h=` `c=` `bg=` `columns=` `color=`

    tile=property sty=normal bg=trans  c= 900 h=55

**tile=title** (82x) `text=` `sty=` `c=` `st=` `w=` `style=`

    tile=title text =@|_select_option


### im Block DIALOG

**tile=button** (127x) `text=` `sec=` `act=` `w=` `id=` `sty=` `menu=` `script=` `tra=` `bg=` `col=` `sce=`

    tile=button text=@save    w=180 act=button1

**tile=button1** (11x) `text=` `act=` `w=` `sec=` `bg=` `id=`

    tile=button1 text=save act=save bg=trans

**tile=button2** (11x) `text=` `act=` `w=` `sec=` `bg=` `id=`

    tile=button2 text=x    act=back bg=trans

**tile=button3** (1x) `id=` `act=` `text=` `w=`

    tile=button3 id=button_back   act=edit   text=EDIT w=200

**tile=input** (62x) `id=` `hint=` `control=` `text=` `cbo=` `cb=` `border=` `bg=` `c=` `color=` `w=`

    tile=input id=#radius  text= #radius hint="here enter number"  cb=red   border=1

**tile=input1** (10x) `id=` `text=` `hint=`

    tile=input1  id=#name  hint ="input email here"

**tile=input2** (4x) `id=` `text=` `hint=`

    tile=input2  id=#pass  hint ="input pass here"

**tile=text** (42x) `text=` `h=` `sty=` `g=` `id=` `s=` `c=` `lat=` `lng=`

    tile=text text=#dialog_message sty=italic g=center

**tile=text1** (7x) `text=` `h=`

    tile=text1   text= #link h=120

**tile=text2** (3x) `text=`

    tile=text2  text="#(end) YYYY-MM-dd [HH:mm:ss]"

**tile=text3** (1x) `text=`

    tile=text3  text=@password

**tile=title** (75x) `text=` `sty=` `c=` `sec=` `tra=` `st=`

    tile=title text=#dialog_title  sty=italicbold c=red


### im Block SECTION

**tile=item** (8x) `text=` `sec=` `act=` `scr=`

    tile=item text= @|_my_favorites sec=topmenu_myscripts


## Funktionen

- `$abs_diff` (2x)  `$abs_diff(#xx, #x_enemy)`
- `$add_days` (5x)  `$add_days(#at,1)`
- `$add_extention` (5x)  `$add_extention(#scriptname,".script")`
- `$add_minutes` (12x)  `$add_minutes(#_current_date_time,1)`
- `$array.add` (1x)  `$array.add(#solved_words_array,#word)`
- `$array.arrays_are_equell` (1x)  `$array.arrays_are_equell(#array_source,#array_solution,#L)`
- `$array.contains` (1x)  `$array.contains(#solved_words_array,#w)`
- `$array.counter` (2x)  `$array.counter(#arr)`
- `$array.get_index` (1x)  `$array.get_index(#list,#start_value)`
- `$array.length` (3x)  `$array.length(#arr)`
- `$array.max` (8x)  `$array.max(#yy_array)`
- `$array.min` (1x)  `$array.min(#val)`
- `$array.sum` (2x)  `$array.sum(#a)`
- `$as_is` (17x)  `$as_is(#function)`
- `$base64_decode` (1x)  `$base64_decode(#t3)`
- `$base64_encode` (1x)  `$base64_encode("Hello")`
- `$change_brightness` (1x)  `$change_brightness(#_directory_images_examples,44.png,#_directory_images_examples,55_bri`
- `$change_contrast` (1x)  `$change_contrast(#_directory_images_examples,sky2.png,#_directory_images_examples,sky2_c`
- `$change_opacity` (1x)  `$change_opacity(#_directory_images_examples,44.png,#_directory_images_examples,55_opacit`
- `$color` (3x)  `$color(#bgcolor_and)`
- `$compute` (2x)  `$compute(#str)`
- `$concat` (34x)  `$concat("#","t_ev_",#k)`  (für Text besser `"selected #(file_name)"`, `"#(@|_result): #(n)"`; alte Namen: con, conc, concate, string.concate)
- `$contains` (27x)  `$contains(#first_name,  #search_sub)`
- `$copy_directory` (1x)  `$copy_directory(APPDIR/files/music, APPDIR/MYDATA/music)`
- `$counter_files` (10x)  `$counter_files(APPDIR/files/images/flags)`
- `$counter_of_records` (2x)  `$counter_of_records(example_intervals)`
- `$crop_image` (1x)  `$crop_image(#_directory_images_examples,44.png,#_directory_images_examples,55_crop.png,4`
- `$crop_to_circle` (1x)  `$crop_to_circle(#_directory_images_examples,44.png,#_directory_images_examples,55_crop_t`
- `$crop_to_ovale` (1x)  `$crop_to_ovale(#_directory_images_examples,44.png,#_directory_images_examples,55_crop_to`
- `$current_ticks` (6x)  `$current_ticks()`
- `$date` (39x)  `$date()`
- `$date.add_minutes` (5x)  `$date.add_minutes(#_current_date_time,8)`
- `$date.current_date_long` (1x)  `$date.current_date_long()`
- `$date.current_long` (1x)  `$date.current_long()`
- `$date.current_time` (2x)  `$date.current_time()`
- `$date.date_format` (3x)  `$date.date_format(#start_date, "dd.MM.yyyy")`
- `$date.days_in_month` (2x)  `$date.days_in_month(#_current_year,#_current_month)`
- `$date.in_interval` (1x)  `$date.in_interval(#date3, #start_date, #end_date)`
- `$date_format` (1x)  `$date_format(#dt[#index], "yyyyMMdd", "dd.MM")`
- `$datetime` (12x)  `$datetime($concat(#analysis_start_datetime," ","00:00:00")`
- `$day_of_week` (1x)  `$day_of_week(#start_month)`
- `$days_in_month` (1x)  `$days_in_month(#YEAR_CALENDAR, #MONTH_CALENDAR)`
- `$decrypt` (1x)  `$decrypt(#string2,#key)`
- `$delete_extention` (1x)  `$delete_extention(#file_name)`
- `$delete_last_symbol` (2x)  `$delete_last_symbol(#str)`
- `$diff_days` (1x)  `$diff_days(#start_date_iso,#end_date_iso,"yyyy-MM-dd")`
- `$draw.get_color` (1x)  `$draw.get_color(b1)`
- `$draw.get_radius` (2x)  `$draw.get_radius(#index)`
- `$draw.get_text_parameters` (1x)  `$draw.get_text_parameters(#text,40)`
- `$draw.get_x1` (2x)  `$draw.get_x1(#k)`
- `$draw.get_x_touch` (1x)  `$draw.get_x_touch()`
- `$draw.get_x_touch_virtual` (1x)  `$draw.get_x_touch_virtual()`
- `$draw.get_y1` (4x)  `$draw.get_y1(#index)`
- `$draw.get_y_touch` (3x)  `$draw.get_y_touch()`
- `$draw.get_y_touch_virtual` (1x)  `$draw.get_y_touch_virtual()`
- `$draw.set_color` (27x)  `$draw.set_color(c_red,red)`
- `$draw.set_text` (70x)  `$draw.set_text(txtr,#k)`
- `$draw.set_x1` (90x)  `$draw.set_x1(0,#hx)`
- `$draw.set_x2` (64x)  `$draw.set_x2(needle,#nx)`
- `$draw.set_y1` (90x)  `$draw.set_y1(0,#hy)`
- `$draw.set_y2` (63x)  `$draw.set_y2(needle,#ny)`
- `$encrypt` (1x)  `$encrypt(#string,#key)`
- `$exist_file` (11x)  `$exist_file(APPDIR/MYDATA/script ,#name_temp)`
- `$fact` (2x)  `$fact(6)`
- `$file.exist` (1x)  `$file.exist(#dirname,#scriptname)`
- `$file.exist_file` (10x)  `$file.exist_file(#_directory_thumbnails,"22_thumbnail.png")`
- `$file.records` (2x)  `$file.records(example_countries)`
- `$file.sum_field` (1x)  `$file.sum_field(buy,#sum,2)`
- `$file_exist` (1x)  `$file_exist(#_directory_main,_trace)`
- `$form.exchange_text` (7x)  `$form.exchange_text(#form,#emptyName,#neighborName)`
- `$form.get_text` (1x)  `$form.get_text(1,#target_tile)`
- `$form.text` (3x)  `$form.text(#form,#name)`
- `$form.tile_text` (1x)  `$form.tile_text(#form,#t_index)`
- `$form.tile_x` (1x)  `$form.tile_x(#form,#tile1)`
- `$form.tile_y` (1x)  `$form.tile_y(#form,#tile1)`
- `$form.touch_position` (3x)  `$form.touch_position()`
- `$format.money` (7x)  `$format.money(#category_total_amount,2,€)`
- `$get_default_value` (11x)  `$get_default_value(form,text,size)`
- `$get_extention` (1x)  `$get_extention(#file_name)`
- `$get_higher_directory` (1x)  `$get_higher_directory(#DIR)`
- `$get_image_info` (1x)  `$get_image_info(#_directory_images_examples,44.png)`
- `$get_message` (353x)  `$get_message(#config_language,"w_feels",#feels)`
- `$get_message_lower` (9x)  `$get_message_lower(#config_language,"downloadmyscript")`
- `$get_message_upper` (1x)  `$get_message_upper(#config_language,"exec_script")`
- `$get_os` (27x)  `$get_os()`
- `$get_unit` (2x)  `$get_unit()`
- `$gray_scale` (1x)  `$gray_scale(#_directory_images_examples,44.png,#_directory_images_examples,55_gray.png)`
- `$hash.get_value` (2x)  `$hash.get_value(1,#countries)`
- `$hash.length` (1x)  `$hash.length(1)`
- `$height_screen` (1x)  `$height_screen()`
- `$input.money` (1x)  `$input.money(#edit_amount,2)`
- `$input_format` (7x)  `$input_format(#email, "email")`
- `$int_to_char` (1x)  `$int_to_char(10)`
- `$invert_colors` (1x)  `$invert_colors(#_directory_images_examples,44.png,#_directory_images_examples,55_invert_`
- `$is_divisible_by_n` (1x)  `$is_divisible_by_n(#index, #every)`
- `$is_integer` (16x)  `$is_integer(#y)`
- `$is_number` (11x)  `$is_number(#D)`
- `$json.add` (15x)  `$json.add(#doc,"participants","Anna")`
- `$json.count` (4x)  `$json.count(#doc,"participants")`
- `$json.get` (33x)  `$json.get(#reply,"json.title")`
- `$json.object` (6x)  `$json.object()`
- `$json.remove` (2x)  `$json.remove(#doc,"participants[0]")`
- `$json.set` (22x)  `$json.set(#payload,"title","BaselScript HTTP")`
- `$json.type` (2x)  `$json.type(#doc,"confirmed")`
- `$json.valid` (9x)  `$json.valid(#response)`
- `$length` (24x)  `$length(#page)`
- `$lower` (11x)  `$lower(#city)`
- `$math.abs` (13x)  `$math.abs(#hx-#food_x)`
- `$math.arccos` (3x)  `$math.arccos(#dlat/#d)`
- `$math.cos` (96x)  `$math.cos(#angle)`
- `$math.decimal` (2x)  `$math.decimal(#value)`
- `$math.max` (3x)  `$math.max(#max_col1, #max_col2)`
- `$math.min` (5x)  `$math.min(#_records, 10)`
- `$math.pow` (1x)  `$math.pow(1 + #rate, #years)`
- `$math.random` (44x)  `$math.random(100,#w-100)`
- `$math.round` (31x)  `$math.round(#h,0)`
- `$math.round_down` (4x)  `$math.round_down(#q,1)`
- `$math.sin` (93x)  `$math.sin(#angle)`
- `$math.sqrt` (5x)  `$math.sqrt(#y)`
- `$math.trunc` (1x)  `$math.trunc( #val_range / #step_val+1)`
- `$math.truncate` (321x)  `$math.truncate($math.sin(#angle)`
- `$music_player_duration` (1x)  `$music_player_duration()`
- `$music_player_position` (1x)  `$music_player_position()`
- `$netto` (1x)  `$netto(119,19)`
- `$notification.can_exact` (1x)  `$notification.can_exact()`
- `$notification.can_post` (1x)  `$notification.can_post()`
- `$notification.count` (11x)  `$notification.count()`
- `$notification.status` (11x)  `$notification.status("test_1")`
- `$os` (3x)  `$os()`
- `$pad_left` (3x)  `$pad_left(7,3)`
- `$pad_right` (1x)  `$pad_right(ab,5,".")`
- `$pow` (1x)  `$pow(1 + #monthly_interest, #months)`
- `$reduce_spaces` (1x)  `$reduce_spaces(#text1)`
- `$regex_extract` (1x)  `$regex_extract("order 4711 ok","([0-9]+)`
- `$regex_match` (1x)  `$regex_match("order 4711","[0-9]+")`
- `$regex_replace` (3x)  `$regex_replace("2026-11-16","([0-9]+)`
- `$remove_double_quotes` (6x)  `$remove_double_quotes(#function)`
- `$replace` (12x)  `$replace(#line,#source,#target)`
- `$reverse` (1x)  `$reverse(#text3)`
- `$rgb_contrast` (1x)  `$rgb_contrast(##color_value)`
- `$rgb_random` (2x)  `$rgb_random()`
- `$rgb_to_hex` (11x)  `$rgb_to_hex(255,0,0)`
- `$rotate_angle` (1x)  `$rotate_angle(#_directory_images_examples,44.png,#_directory_images_examples,55_rotate_9`
- `$round` (20x)  `$round(#last_value,0)`
- `$round_down` (1x)  `$round_down(#min_val_raw,#step_val)`
- `$round_up` (1x)  `$round_up(#max_val_raw,#step_val)`
- `$scale_image` (1x)  `$scale_image(#_directory_images_examples,44.png,#_directory_images_examples,55_scale_w_h`
- `$sha256` (1x)  `$sha256("abc")`
- `$shout` (1x)  `$shout(baselscript)`
- `$split_to_string` (1x)  `$split_to_string(#w,",")`
- `$split_using_separators` (1x)  `$split_using_separators(#str,"+-/*=")`
- `$square` (1x)  `$square(12)`
- `$start_with` (6x)  `$start_with(#a,"END")`
- `$starts_with` (3x)  `$starts_with(#first_name, #search_name, lower)`
- `$string.add_leading_symbols` (5x)  `$string.add_leading_symbols(#MONTH_CALENDAR,"0",2)`
- `$string.contains` (7x)  `$string.contains(#str,"xx")`
- `$string.insert_separator` (1x)  `$string.insert_separator(#string," ")`
- `$string.length` (1x)  `$string.length(#DIR)`
- `$string.lower` (1x)  `$string.lower(#text3)`
- `$string.remove_spaces` (1x)  `$string.remove_spaces(#str)`
- `$string.replace` (28x)  `$string.replace(#n_lat,",",".")`
- `$string.reverse` (1x)  `$string.reverse(#text3)`
- `$string.split_to_array` (1x)  `$string.split_to_array(#temp_line," ")`
- `$string.upper` (4x)  `$string.upper(#list_title,0,1)`
- `$strings_to_dateformat` (6x)  `$strings_to_dateformat(#DAY_CALENDAR,#MONTH_CALENDAR,#YEAR_CALENDAR,"yyyy-MM-dd")`
- `$substr` (56x)  `$substr(#page,0,200)`
- `$substr_between` (1x)  `$substr_between(#song,#key,"/")`
- `$substring` (4x)  `$substring(#seq,#i,1)`
- `$to_jpg` (1x)  `$to_jpg(#_directory_images_examples,44.png,#_directory_images_examples,55jpg.jpg,9)`
- `$to_lower` (1x)  `$to_lower(#config_language)`
- `$to_upper` (6x)  `$to_upper(#analysis_by_category)`
- `$trim` (5x)  `$trim(#script_search)`
- `$trim_leading_symbols` (1x)  `$trim_leading_symbols(#MONTH_CALENDAR,"0")`
- `$trim_start` (1x)  `$trim_start(#line)`
- `$trunc` (3x)  `$trunc(#y_top_scaled)`
- `$truncate` (1x)  `$truncate(#y)`
- `$unit` (7x)  `$unit()`
- `$upper` (16x)  `$upper("add at the beginning of the line")`
- `$url_decode` (1x)  `$url_decode(#t1)`
- `$url_encode` (3x)  `$url_encode(#city)`
- `$uuid` (1x)  `$uuid()`
- `$value` (10x)  `$value(#index)`
- `$width_virtual` (1x)  `$width_virtual()`

## Systemvariablen

- `#_DX` (4x)
- `#_DY` (7x)
- `#_SELECTED_DIRECTORY` (3x)
- `#_SELECTED_FILE` (8x)
- `#_access_ok` (2x)
- `#_access_required` (2x)
- `#_backup_count` (2x)
- `#_backup_error` (5x)
- `#_backup_file` (4x)
- `#_backup_result` (5x)
- `#_backup_versions` (2x)
- `#_battery_charging` (1x)
- `#_battery_level` (1x)
- `#_birthday` (3x)
- `#_buttons_dialog_trans` (1x)
- `#_buttons_trans` (1x)
- `#_caller` (1x)
- `#_cb1_checked_box` (5x)
- `#_cb2_checked_box` (5x)
- `#_check_count` (1x)
- `#_check_ok` (1x)
- `#_check_report` (1x)
- `#_check_risky` (2x)
- `#_check_text` (1x)
- `#_check_warnings` (1x)
- `#_city` (3x)
- `#_clipboard` (3x)
- `#_clipboard_error` (3x)
- `#_clipboard_result` (3x)
- `#_compass` (25x)
- `#_compass_accuracy` (3x)
- `#_compass_dir` (3x)
- `#_compass_error` (3x)
- `#_compass_result` (3x)
- `#_config_trace_save` (1x)
- `#_contact_count` (3x)
- `#_count_of_records` (24x)
- `#_counter_of_records` (16x)
- `#_crypto_error` (3x)
- `#_crypto_filter_error` (1x)
- `#_crypto_filter_result` (1x)
- `#_crypto_rekey_count` (1x)
- `#_crypto_rekey_error` (1x)
- `#_crypto_rekey_result` (2x)
- `#_crypto_result` (20x)
- `#_current_0day` (4x)
- `#_current_0month` (4x)
- `#_current_date_time` (36x)
- `#_current_day` (6x)
- `#_current_month` (8x)
- `#_current_month_name` (4x)
- `#_current_weekday` (4x)
- `#_current_year` (8x)
- `#_database_backup_path` (5x)
- `#_database_backup_result` (4x)
- `#_database_path` (4x)
- `#_database_restore_path` (1x)
- `#_database_restore_result` (1x)
- `#_database_restore_safety_path` (1x)
- `#_database_result` (21x)
- `#_day_of_year` (4x)
- `#_days_in_month` (2x)
- `#_delete_record` (2x)
- `#_device_error` (20x)
- `#_device_features` (1x)
- `#_device_has` (14x)
- `#_device_result` (52x)
- `#_dir` (6x)
- `#_direction` (18x)
- `#_directory_files` (140x)
- `#_directory_files_examples` (1x)
- `#_directory_images_examples` (27x)
- `#_directory_images_flags` (3x)
- `#_directory_main` (13x)
- `#_directory_music_examples` (2x)
- `#_directory_my_files` (104x)
- `#_directory_my_script` (6x)
- `#_directory_my_sound` (1x)
- `#_directory_schemes` (7x)
- `#_directory_script` (5x)
- `#_directory_sound_examples` (2x)
- `#_directory_temp` (4x)
- `#_directory_thumbnails` (6x)
- `#_directory_video` (1x)
- `#_download_error` (4x)
- `#_edit` (5x)
- `#_encrypting_code` (1x)
- `#_ensure_column_added` (1x)
- `#_ensure_column_result` (1x)
- `#_entered_access_key` (2x)
- `#_error` (67x)
- `#_error_message` (5x)
- `#_error_script` (7x)
- `#_event_count` (4x)
- `#_exist` (6x)
- `#_exist_file` (6x)
- `#_field` (10x)
- `#_first_id` (2x)
- `#_first_name` (1x)
- `#_fragment` (2x)
- `#_geste_down` (1x)
- `#_geste_left` (1x)
- `#_geste_right` (1x)
- `#_geste_up` (1x)
- `#_height_device` (2x)
- `#_height_virtual` (46x)
- `#_http_body` (13x)
- `#_http_error` (2x)
- `#_http_ok` (3x)
- `#_http_status` (10x)
- `#_id` (4x)
- `#_image_height` (3x)
- `#_image_width` (4x)
- `#_json_error` (9x)
- `#_last_id` (6x)
- `#_last_name` (1x)
- `#_lat` (5x)
- `#_left_days_year` (4x)
- `#_list_columns_result` (2x)
- `#_location_accuracy` (1x)
- `#_location_error` (4x)
- `#_location_result` (4x)
- `#_lon` (5x)
- `#_long` (3x)
- `#_mid_master_password` (43x)
- `#_name` (14x)
- `#_network_online` (2x)
- `#_new_access_key` (8x)
- `#_notes_exist` (14x)
- `#_notification_error` (23x)
- `#_notification_id` (2x)
- `#_notification_result` (7x)
- `#_notification_status` (27x)
- `#_num` (10x)
- `#_old_access_key` (4x)
- `#_orientation` (72x)
- `#_orientazion` (1x)
- `#_parent_script` (6x)
- `#_photo_file` (3x)
- `#_pick_day` (1x)
- `#_pick_file` (1x)
- `#_pick_month` (1x)
- `#_pick_time` (2x)
- `#_pick_year` (3x)
- `#_protected_add_result` (13x)
- `#_protected_init_result` (2x)
- `#_rb1_checked_radiobutton` (4x)
- `#_rb2_checked_radiobutton` (4x)
- `#_rb3_checked_radiobutton` (4x)
- `#_received_file` (3x)
- `#_received_name` (2x)
- `#_records` (5x)
- `#_repeat_access_key` (4x)
- `#_ri00_checked_box` (6x)
- `#_ri05_checked_box` (6x)
- `#_ri10080_checked_box` (6x)
- `#_ri1440_checked_box` (7x)
- `#_ri15_checked_box` (6x)
- `#_ri180_checked_box` (6x)
- `#_ri2880_checked_box` (6x)
- `#_ri30_checked_box` (7x)
- `#_ri60_checked_box` (6x)
- `#_ri720_checked_box` (6x)
- `#_save_error` (3x)
- `#_save_result` (2x)
- `#_scaling` (1x)
- `#_scaling_config` (1x)
- `#_scaling_mode` (34x)
- `#_scroll_width` (3x)
- `#_security_result` (6x)
- `#_select_record` (35x)
- `#_selected_button_text` (10x)
- `#_selected_id` (1x)
- `#_selected_index` (7x)
- `#_selected_name` (12x)
- `#_selected_text` (1x)
- `#_selected_value` (3x)
- `#_sensor_error` (6x)
- `#_sensor_result` (25x)
- `#_sensor_value` (1x)
- `#_sensor_x` (2x)
- `#_sensor_y` (2x)
- `#_share_error` (1x)
- `#_share_result` (1x)
- `#_skip_record` (27x)
- `#_sp1_selected` (1x)
- `#_sp2_selected` (1x)
- `#_street` (3x)
- `#_sw1_checked_switch` (3x)
- `#_sweep_direction` (1x)
- `#_switch` (7x)
- `#_tab` (5x)
- `#_table` (14x)
- `#_tb3_checked_toggle` (2x)
- `#_text_height` (1x)
- `#_text_width` (1x)
- `#_themes_exist` (12x)
- `#_tmp` (5x)
- `#_typ` (9x)
- `#_usable_height` (3x)
- `#_value` (6x)
- `#_width_device` (3x)
- `#_width_virtual` (96x)
- `#_wrong_encrypting_code` (3x)
- `#_x` (4x)
- `#_y` (5x)


=== ФАЙЛ A_SQL.md ===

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


=== ФАЙЛ B_FILES.md ===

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


=== ФАЙЛ C_FOLDERS.md ===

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


=== ФАЙЛ D_FLOW.md ===

# BaselScript: справочник. D. Вызовы, поток, сцены

Метки: **[запуск]** проверено на MED_REMINDER (Windows/Android), **[док]** из FOR_AI/semantics (03, 04, 01; у них свои регрессионные проверки), **[код]** прочитано в исходниках.

## Структура
- `SCENE=N title="..." cs=white` ... `END SCENE`. Все сцены в одном файле. `SECTION init` сцены выполняется при каждом `call scene=N`. [запуск]
- Блоки: `SECTION имя`/`ACTION имя` ... `END`, `FORM`, `LIST`, `MENU`, `DIALOG`, `POPUPMENU`. SECTION и ACTION имеют **одно общее пространство имён**. [док]
- Секции и действия ищутся только в текущей сцене; исключение: id, **содержащий** `g_` в любом месте. Отсутствующая цель пропускается молча. Валидатор печатает `VALIDATOR WARNING` в `_trace`. [код + запуск]
- Продолжение длинной строки: `\` в конце каждой продолжаемой строки. Круглые скобки строку не продолжают. [док]

## call
| Форма | Что делает | Статус |
|---|---|---|
| `call section=NAME` / `sec=` | выполняет секцию/действие текущей сцены | [запуск] |
| `call scene=N [section=S]` | переход в сцену (выполняется её `init`, либо указанная секция) | [запуск] |
| `call list=NAME`, `call menu=NAME`, `call dialog=NAME` | показать блок интерфейса | [запуск] list/menu |
| `call script=NAME` / `scr=` [`scene=` `section=`] | запуск другого скрипта. По умолчанию scene=1, section=init. `call script=back` возвращает к вызвавшему скрипту (или в главное меню) | [запуск] back; [док] остальное |
| `call site=#url`, `call google=...`, `call voice=#text sec=..`, `call speak=#text` | интеграции платформы; в проверке ссылок не участвуют | [док] |
| `call` с целью из переменной | поддерживается Windows, не использовать для нового кода | [док] |

Данные между сценами передаются только глобальными `#переменными` (параметров у секций нет). [запуск]

## Условия
`if` / `elseif` / `else` / `endif`. Операторы: `==  !=  >  <  >=  <=  contains  ><  <>  &&  &  ||`. Равенство только `==`, не `=`. Вложенные `if` допустимы. Каждому `if` нужен `endif` (проверка парности в валидаторе). [док + запуск]

**`switch`** (вместо длинной цепочки `if/elseif`; выполняется одна ветка, без проваливания):

```
switch #mode
   case 1
      ...
   case 2, 3
      ...
   case "red", "orange"
      ...
   default
      ...
endswitch
```

`case a, b` значит «a или b». Строки в кавычках. После `switch` пишется переменная или вызов функции (подставляется в каждое сравнение). `default` не обязателен и стоит последним. `switch` можно вкладывать. Внутри себя превращается в `if/elseif/else/endif`. Тест: `17_13_test_switch`.


## Циклы
| Команда | Синтаксис | Статус |
|---|---|---|
| while | `while #i < #n sec=ИМЯ`. Условие проверяется перед каждым проходом; тело в секции ИМЯ | [запуск] |
| foreach | `foreach #item in #array[] sec=ИМЯ` | [док] |
| for | `for #i=0 step=1 to=9 section=ИМЯ` (единой грамматики нет, формы копировать из рабочих скриптов) | [док] |
| break / continue | действуют на ближайший активный цикл | [док] |

Нет `endwhile`, `endfor`, фигурных скобок, `switch`, `try/catch`. Счётчик нужно инициализировать до `#n=#n+1`, иначе «operand is not digit!». [док + запуск]

## Прочее управление
| Команда | Назначение | Статус |
|---|---|---|
| return | выход из текущей секции/действия | [запуск] |
| exit | выход из скрипта; `exit from app` закрывает программу | [код] |
| delay | пауза | [код] |
| message / message_short / message_long | сообщение (`message "text"`, `message "text #(var)"`) | [запуск] |
| trace "текст" | строка в файл `_trace` (Windows: `C:\baselscript\_trace`); также `trace_as_is`, `trace_full` | [запуск] |
| debug #a #b "text" | вывод переменных для отладки | [контракт] |
| assert | `assert <условие> [message=...]` | [контракт] |
| test_run | `test_run dir=PATH [manifest=FILE] [mode=all|runtime|validator] [verbose=0|1]` | [контракт] |
| run, reload | запуск/перезагрузка (параметры в документации не описаны) | [код] |
| `#x=выражение` | присваивание; `=` только присваивание | [запуск] |
| `array`, `const`, `set`, `add`, `change`, `clear`, `remove`, `reverse`, `sort`, `unique`, `join`, `split`, `copy_array`, `insert_*` | команды работы с массивами и переменными. Синтаксис есть только у `sort array=#a [order=asc|desc]`, `reverse array=#a`, `unique array=#a`, `remove array=#a index=n` | [контракт] |

## Ловушки
1. `read ... act=` НЕ цикл (это фильтр). Циклы только через `while`/`foreach` с `sec=`.
2. Вызов секции чужой сцены ничего не делает и не сообщает об ошибке.
3. Имена с `g_` где угодно (`reg_one`, `msg_x`) становятся глобальными.
4. Нельзя придумывать формы `call`: `goto`, `invoke`, `execute`, `show_list()` не существуют. [док]


=== ФАЙЛ E_SCREEN.md ===

# BaselScript: справочник. E. Экран: формы, списки, меню, диалоги

Метки: **[запуск]** проверено на MED_REMINDER (Windows/Android), **[док]** FOR_AI/semantics (05_ui, form.md, 21_list.md, dialog.md), **[код]** прочитано в исходниках.

## Показ блока
`draw form=ИМЯ` (форма; повторный вызов перерисовывает с текущими значениями переменных) [запуск]; `call list=ИМЯ`, `call menu=ИМЯ`, `call dialog=ИМЯ` [запуск list/menu]; `redraw` [контракт].

## FORM
`FORM имя` ... `END`, внутри строки `tile=ТИП параметры`. [запуск]

| Тип | Основные параметры |
|---|---|
| text | `x y w g=center s=40 c=#цвет text="..."`; одностроковому тексту `height` не задавать [док] |
| input | `id=#var x y w text=#var sty=bold` (поле ввода, значение в `#var`) |
| button | `id x y w text=... sec=ИМЯ` или `act=ИМЯ` (событие). `text=#var` подставляет значение. `visible=#var` показывает/скрывает (0/1) [запуск] |
| image, property/prop, checkbox, radiobutton, seekbar, spinner, switch, togglebutton | [док], параметры по примерам |
Размеры: виртуальная ширина **800** (портрет) / **1280** (альбом). Портрет: `x=40..60`, `w=680..720`. Две колонки в альбоме: `x=60 w=550` и `x=670 w=550`. [док]
Цели событий: `sec=`/`section=`, `act=`/`action=`, `scene=`/`sce=`, `script=`/`scr=`. [док]

## LIST
```
LIST имя
    tile=title text="..."
    tile=item text=#поле row=1 col=1 w=280 c=#000000 sty=bold
    tile=button text="<" sec=back
    tile=select sec=select_row
END
```
- Источник: переменные записи `file ... record=(...)` + `read`, либо `tile=file name=ИМЯ` (файл-источник). [запуск + док]
- `row`/`col`: строка и столбец внутри одной записи; одинаковый `row` = в одной линии; ширины сверять через `w`. [док]
- `tile=select sec=ИМЯ`: нажатие на строку вызывает секцию; поля выбранной записи доступны как `#переменные` записи. [запуск]
- Составной текст: `text="#(a) #(b)"`; в списках секция + рабочая переменная `#var="#(a) #(b)"`, затем `tile=item text=#var`. [док]
- `LIST view имя` — модификатор `view`. Динамический список: `clear list_view=имя`, `create tile=...`, `call list=имя`. [док]
- Кнопки внизу экрана: tile=button с `text="..."` и `sec=`; "<" обычно ведёт в `back`.

## MENU
```
MENU имя
    tile=title text="..."
    tile=item text="Пункт" sec=секция
END
```
Показ: `call menu=имя` из секции кнопки. Пункт вызывает секцию текущей сцены. Динамическое меню: `clear menu=m`, `create tile=title ...`, `create tile=item1 text=... sec=...`, `call menu=m`. [запуск + док]

## DIALOG
`DIALOG имя` ... `END` с `tile=title`, `tile=input1 id=#var`, `tile=button1 text=... act=...`; показ `call dialog=имя`. [док]

## Прочие экранные команды
`message`, `echo`, `print` (вывод), `select` (системный выбор файла: после выбора `#_SELECTED_FILE`, `#_SELECTED_DIRECTORY`; Android копирует файл в MYDATA/temp) [док], `CLIPBOARD_SET value=#v` (результат `#_clipboard_result`/`#_clipboard_error`) [док], `grid` [контракт].

## Ловушки
1. Файл-источник `file ... record=(...)` объявляется внутри сцены до `read`.
2. `id=` у `tile=input` — переменная (`#e_drug`), не имя элемента.
3. После `draw form=` форма отражает значения на момент вызова: после смены переменной вызвать `draw` ещё раз (так сделано в `apply_pick`). [запуск]
4. Пустые поля в CSV для списка давали «индекс вне диапазона» на Windows (см. B_FILES).


=== ФАЙЛ F_NOTIFY_TIMERS.md ===

# BaselScript: справочник. F. Уведомления и таймеры

Метки: **[запуск]** проверено (MED_REMINDER, Windows и Android, 2026-11-13/14), **[код]** прочитано в исходниках, **[док]** FOR_AI.

## Уведомления по расписанию
| Команда | Синтаксис | Статус |
|---|---|---|
| notification_schedule | `notification_schedule id=ID at="yyyy-MM-dd HH:mm:ss" timezone=AREA title="TEXT" text="TEXT" mode=exact|inexact repeat=none|daily|weekly` | [запуск] |
| notification_cancel | `notification_cancel id=ID` | [запуск] |
| notification_refresh | `notification_refresh` | [код] |
| notification_permission | `notification_permission kind=notifications|exact` | [код] |

Результаты и функции: `$notification.count()` (число запланированных) [запуск], ещё 3 функции `$notification.*` в I_FUNCTIONS.
- Прошедшее время даёт статус `invalid` («scheduled time must be in the future»). Это не сбой, а нормальный отказ. [запуск]
- Идентификатор неизменный: повторная постановка того же `id` заменяет задание. В MED_REMINDER `id = med_<doseId>_<yyyy-MM-dd>_<минут>`. [запуск]
- Android: `BaselScheduler`, задания хранятся в SQLite, будильник AlarmManager; `mode=inexact` может сработать с задержкой, `mode=exact` приходит точно (проверено 26.12.2026 при закрытом приложении). Полный образец с повтором и «отложить»: `REMINDER_INTERVALS_ANDROID`, правило 46 в M_RULES. После обновления 2026-11-14: канал `baselscript_scheduled_reminders_v2` со звуком и вибрацией (три импульса), старый канал v1 удаляется; настройки канала меняются только созданием нового id. [запуск Android до звука; звук/вибрация собраны, но на телефоне ещё не проверены]
- Windows: `WinScheduler` (Program.cs), задания **только в памяти**, при закрытии программы теряются; таймер DispatcherTimer раз в 5 секунд; вывод через NotifyIcon. Нужно разрешение уведомлений Windows и выключенный «Не беспокоить». MED_REMINDER поэтому планирует заново при каждом запуске, если `$notification.count()` равен нулю. [запуск]
- `vibrate` отдельной командой не рекомендуется: вибрация — свойство уведомления. [док]

## Таймеры
| Команда | Синтаксис | Статус |
|---|---|---|
| start_timer | `start_timer number=<1-7,9> interval=<мс> sec=<секция>` | [контракт] |
| stop_timer | `stop_timer [number=N]` (без номера останавливает все таймеры скрипта) | [контракт] |
| timer | `timer ...` (определение таймера, префикс `timer`) | [код] |
| start / stop `timer` | `start timer ...`, `stop timer ...` | [код] |

## Датчики и местоположение (Android)
`location [mode=get|stop] [sec=..] [timeout=..]`, `get_location`, `stop_location`, `compass`, `start_compass sec=.. [interval=мс]`, `get_compass sec=..`, `stop_compass`. Windows: `location` ставит `#_location_error`. [контракт]

**Слежение за позицией** [запуск, Android, 26.12.2026]: `get_location sec=got_fix follow=1` вызывает `got_fix` снова после каждого перемещения (от 2 м) до `stop_location`; при смене скрипта или сцены слежение прекращается само, в фоне GPS отдыхает. Без `follow=1` позиция приходит один раз и может быть старше на срок до 2 минут. Для «где моя машина», прогулок и расстояния до цели нужен `follow=1`. В `got_fix` запускать `start_compass` только один раз (флаг), иначе компас каждый раз начинает заново; если телефон не поворачивают, компас молчит, поэтому стрелку после новой позиции перерисовывать самим. Образец: `07_20_where_is_my_car`.

## Резервные копии и обмен
`backup_create file=NAME|auto`, `backup_restore file=NAME dir=DIR`, `save_as file=NAME dir=DIR [name=NAME]` (системный диалог сохранения; результат `#_save_result`, `#_save_error`), `share text=".." [title=".."]` / `share file=NAME dir=DIR` (Android; результат `#_share_result`, `#_share_error`). [контракт]


=== ФАЙЛ G_GRAPHICS.md ===

# BaselScript: справочник. G. Графика и диаграммы

Метки: **[док]** FOR_AI/semantics (13_graphics, 14_charts; у них собственные проверки), **[контракт]** `actions.def`. Запуском на MED_REMINDER не проверялось.

## Графическая сцена
```
SCENE=1 name="graphics" mode=graphic
SECTION init
    clear canvas=1
    draw tile=circle id=c1 x1=300 y1=300 rad=100 c=blue fil=1 sw=5
    draw canvas=1
END
END SCENE
```
Примитивы `draw tile=ТИП`: rect, circle (`x1 y1 rad`), ellipse (`x1 y1 w h`), line (`x1 y1 x2 y2`), point, text (`x1 y1 s=размер text=`), arc, sector (`radius start_angle sweep_angle`), segment, polygon (`x1=#массив y1=#массив`), image, property/prop (состояние для следующих примитивов). Общие: `c=цвет`, `fil=1` (заливка), `sw=` (толщина), `id=`. Новые имена примитивов не придумывать. Функции `$draw.*` (27 штук) в I_FUNCTIONS. [док]

## Диаграммы
Порядок: `CHART_BEGIN type=... [bg=...]` → `CHART_SET ...` → источник данных → `[CHART_BIND ...]` → `CHART_DRAW`. `CHART_BEGIN` сбрасывает состояние.
- Типы: bars (`bar`), grouped, stack (`stacked`), line, scatter, lollipop, dot, pie, donut.
- Данные: `CHART_VALUES_FROM_ARRAY #values_array=(100,160,...)`, `CHART_LABELS_FROM_ARRAY #labels=("A","B")`, `CHART_VALUES_FROM_FILE file=#f record=(#date:"DATE",#value:"VALUE") header=yes`, `CHART_BIND x=#date y=(#a:Apples,#b:Bananas)`, `CHART_ARRAY_VALUES|LABELS|COLORS`, `CHART_COLORS_FROM_ARRAY`, `CHART_LINE`.
- Заголовки: `CHART_SET title="..." subtitle="..."`.


=== ФАЙЛ H_SECURITY.md ===

# BaselScript: справочник. H. Безопасность и криптография

Метки: **[док]** FOR_AI/semantics/12_security_crypto.md, **[контракт]** `actions.def`. Запуском в нашем сеансе не проверялось.

Два разных уровня, не смешивать: `CRYPTO_*` (шифрование данных приложения) и `SQL_SECURITY_*` (состояние безопасности интерпретатора, работает с системной базой `baselscript.db`, `db_use` не нужен).

## CRYPTO_*
| Команда | Синтаксис | Результат |
|---|---|---|
| CRYPTO_ENCRYPT | `CRYPTO_ENCRYPT value=<v> key=<k> OUTPUT(#out)` | `#_crypto_result` ("1" = успех), `#_crypto_error` |
| CRYPTO_DECRYPT | `CRYPTO_DECRYPT value=<v> key=<k> OUTPUT(#out)` | то же |
| CRYPTO_FILTER_CSV | `CRYPTO_FILTER_CSV input=A.csv output=B.csv dir=#_directory_files key=#k query=#q columns=#cols` | `#_crypto_filter_result`, `#_crypto_filter_error` |
| CRYPTO_REKEY_DATABASE | перешифровка полей базы новым ключом | `#_crypto_rekey_result`, `#_crypto_rekey_count`, `#_crypto_rekey_error` |
Непустой `OUTPUT` не доказывает успех: всегда проверять `#_crypto_result`. Мастер-пароль не хранить в открытом виде: проверять расшифровкой известного контрольного значения. Перед `REKEY` делать копию базы. [док]

## SQL_SECURITY_*
`SQL_SECURITY_ADD_PROTECTED_SCRIPT master=<s> script=<s> OUTPUT(#x)`, `..._SET_PROTECTED_SCRIPTS`, `..._INIT_PROTECTED_SCRIPTS OUTPUT(#x)`, `..._IS_UNLOCKED`, `..._NEEDS_ACCESS_KEY`, `..._ACCESS_ENABLED`, `..._VERIFY_ACCESS_KEY`, `..._SET_ACCESS_KEY`, `..._CHANGE_ACCESS_KEY`, `..._DISABLE_ACCESS_KEY`. Параметры, кроме отмеченных, в документации не описаны. Перед любой `SQL_*` проверяются права скрипта (`CheckSqlAccess`). [код]


=== ФАЙЛ I_FUNCTIONS.md ===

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


=== ФАЙЛ J_ARRAYS.md ===

# BaselScript: справочник. J. Массивы, hash-массивы, строки

Метки: **[запуск]** проверено на MED_REMINDER, **[код]** выбор ветки и разбор параметров прочитаны в Program.cs/Actions.cs (запуском не проверено), **[контракт]** синтаксис есть в `actions.def`, **[док]** FOR_AI/semantics/07.

Все команды выбираются по имени и словам в параметрах (см. B_FILES: ошибка в имени параметра отправляет команду в другую ветку или никуда).

## Простые массивы
| Команда | Синтаксис | Статус |
|---|---|---|
| объявление | `array name=#a[10] value=(x,y,z)` (также `array #a[10]`); пробелы в значениях защищать как `~~~`; пустое имя даёт ошибку «definition array is bad» и завершает скрипт | [код] |
| чтение/запись | `#x=#a[#i]`, `#a[#i]=значение`; индексы с нуля | [запуск] |
| clear | `clear array=#a` | [код] |
| copy_array | `copy_array from=#a to=#b`: копирует все элементы (создаёт `#b` нужного размера); без `from=` ошибка и завершение скрипта | [код] |
| sort | `sort array=#a [order=asc|desc]` | [контракт] |
| reverse | `reverse array=#a` | [контракт] |
| unique | `unique array=#a` | [контракт] |
| remove | `remove array=#a index=n` | [контракт] |
| split | `split string=#text delimiter=; array=#parts`: делит строку по ОДНОМУ символу-разделителю; пробел как разделитель писать как `♦`, знак `=` как `☻` | [код] |
| foreach | `foreach #item in #a[] sec=ИМЯ` | [док] |
Функции массивов `$array.*` (counter, min, max, sum, count_of_string, count_of_value, clear, contains, add, arrays_are_equell, get_first_index) перечислены в I_FUNCTIONS. [контракт]

Массивы, которые создаёт `read file=...`: `#<поле>_array[#i]`, число записей в `#_count_of_records`. [запуск]

## Hash-массивы (ключ → значение), номера 1..5 и далее
| Команда | Синтаксис | Статус |
|---|---|---|
| set | `set hash_array=N key=K value=V [mode=..]`; также `from_array...` для заполнения из массивов | [код] |
| remove | `remove hash_array=N key=K` | [код] |
| clear | `clear hash_array=N` | [код] |
| parsing | `parsing hash_array=N string=#text delimiter==`: разбирает строку вида `k=v k2=v2` в hash-массив (разделитель по умолчанию `=`) | [код] |
| copy | `copy ... hash_array`: копирование hash-массива | [код] |
| в массивы | разворачивание hash-массива в два массива (ключи, значения) | [код] |
Функции: `$hash_array.get_value`, `$hash_array.length` (I_FUNCTIONS). Полная грамматика изменения hash-массивов в документации не описана, использовать рабочие примеры из `FOR_AI/evidence/R16_HASH_ARRAY_REAL_OK.script`. [док]

## Строки и константы
| Команда | Назначение | Статус |
|---|---|---|
| const | `const ...` определение константы | [код] |
| preformat | `preformat input=... output=...`: форматирование значения | [код] |
| insert_before / insert_after (и `insert_line_*`) | вставка текста/строки в файл или список | [код] |
| merge, merge_all_scripts, rewrite_all_scripts | сборка нескольких скриптов в один файл и обратно (служебные) | [код] |
| join | `join rec...`: склейка записей | [код] |
Строковые функции `$string.*` (33 штуки), `$concat(...)` в I_FUNCTIONS; `$concat` проверен запуском. [запуск]

## Ловушки
1. Специальные символы-заместители: `♦` = пробел, `☻` = `=` внутри значений параметров. Пользователю их вводить не надо, но они встречаются в сообщениях и в `_trace`.
2. Индексированная запись в параметре (`#a[#i]`) подставляется перед выполнением команды; сложные выражения внутри `[...]` лучше вынести в отдельную переменную. [запуск: так сделано в `plan_idx`]
3. Всегда создавайте массив прежде, чем писать в него по индексу.
4. Нет методов `.push()`, `.map()`, `.filter()`, литералов массивов как в других языках. [док]


=== ФАЙЛ K_DEVICE.md ===

# BaselScript: справочник. K. Телефон и устройство (Android)

Метки: **[код]** написано и прочитано в исходниках, **[запуск]** проверено на телефоне. Статус на 2026-11-15: календарь, датчики и инструменты «прошли» ручную проверку пользователя, команды из раздела 5 (файл, фото, контакты, интернет) **написаны, но ещё не собраны и не проверены**.

Общее для всех команд раздела:
- Результат: `#_device_result` (1 = успех, 0 = ошибка) и `#_device_error` (текст; при отмене пользователем: `cancelled`).
- Команды с `sec=<секция>` не ждут: скрипт идёт дальше, секция вызывается, когда ответ готов (диалог закрыт, данные прочитаны). Так устроены всё, что открывает окно или просит разрешение.
- На Windows эти команды не работают: `#_device_result` = 0, текст «only available in the Android version». Исключение: `http_get` / `http_post` работают и там. Скрипты только для Android проверяют `$get_os()` и при Windows выходят с сообщением.
- Разрешения Android: окно запроса показывается при первом вызове. Если пользователь отказал, команда вернёт ошибку со словом `permission`; включить вручную: настройки телефона → приложения → BaselScript → разрешения. Разрешение должно быть объявлено в **корневом** `AndroidManifest.xml` проекта (а не в `Properties\`), иначе окно запроса вообще не появится.

## 1. Информация об устройстве
| Команда | Что делает | Результат |
|---|---|---|
| `device_has <feature>` | есть ли в телефоне часть: compass accelerometer gyroscope light pressure proximity steps humidity temperature gps camera flashlight vibrator nfc bluetooth wifi telephony fingerprint | `#_device_has` = 1/0; `device_has all` даёт список в `#_device_features` |
| `get_battery` | заряд батареи; необязательно `to=#bat charging=#ch` кладёт значения сразу в свои переменные | `#_battery_level` (0..100), `#_battery_charging` (1/0), а также `#bat`, `#ch`, если заданы `to=`/`charging=` |
| `get_network` | тип связи | `#_network_type` (wifi / mobile / ethernet / other / none), `#_network_online` (1/0) |
| `get_device` | модель телефона | `#_device_model`, `#_device_manufacturer`, `#_device_android`, `#_device_sdk`, `#_device_language` |

Зачем: скрипт сначала проверяет, что нужная часть есть, и только потом её использует (`device_has accelerometer` перед уровнем). Windows: `get_battery` на компьютере без батареи даёт 100 и «заряжается» (с 26.12.2026); `get_network`, `device_has` работают по-своему (на ПК только Wi-Fi определяется как «есть»).

## 2. Управление телефоном
| Команда | Синтаксис | Заметка |
|---|---|---|
| `keep_screen_on` | `keep_screen_on on` / `off` | экран не гаснет, пока работает скрипт |
| `brightness` | `brightness level=0..100` или `level=auto` | яркость только самого приложения |
| `flashlight` | `flashlight on` / `off` / `toggle` | фонарик, разрешение не нужно |
| `clipboard` | `clipboard set text="..."`, `clipboard get` | буфер обмена; результат get в `#_clipboard` |
| `dial` | `dial number=+41...` | открывает телефон с номером, звонок нажимает пользователь |
| `sms` | `sms number=+41... text="..."` | открывает SMS с готовым текстом, отправку нажимает пользователь |

Примеры: `07_10_device_tools`, `07_16_sos_light` (фонарик по таймеру).

## 3. Датчики
`start_sensor type=<тип> sec=<секция> [interval=<мс>] [force=<g>]` измеряет всё время, `get_sensor type=<тип> sec=<секция>` один раз, `stop_sensor [type=<тип>]` останавливает (без типа: все). Датчики сами останавливаются, когда пользователь уходит из скрипта.

| Тип | Результат |
|---|---|
| accelerometer | `#_sensor_x/y/z` (м/с²), `#_sensor_value` = сила |
| gyroscope | `#_sensor_x/y/z` (рад/с) |
| tilt | `#_sensor_x` = градусы вправо, `#_sensor_y` = градусы вперёд; 0/0 = телефон лежит ровно |
| shake | секция вызывается при встряхивании; `force=2.2` по умолчанию, больше число = сильнее нужно трясти |
| light / pressure / proximity / humidity / temperature | `#_sensor_value` (люксы / гПа / см / % / °C); секция вызывается только при изменении значения |
| steps | `#_sensor_value` = шаги с момента `start_sensor` (`get_sensor`: с перезагрузки телефона); нужно разрешение «Физическая активность» |

Общие переменные: `#_sensor_type`, `#_sensor_result` (1/0), `#_sensor_error`. Если датчика нет, ответ: «this device has no ... sensor».
Примеры: `07_11_device_sensors` (пункт «TEST ALL» проверяет все датчики), `07_14_spirit_level` (уровень), `07_18_pedometer` (шагомер).

## 4. Календарь и диалоги даты/времени
| Команда | Синтаксис | Заметка |
|---|---|---|
| `calendar_add` | `calendar_add title="..." start="2026-12-03 09:30" [end=..\|duration=<мин>] [place=".."] [note=".."] [allday=1]` | открывает экран нового события календаря телефона, заполненный; сохраняет пользователь; разрешение не нужно |
| `calendar_open` | `calendar_open [date="2026-12-03"]` | показывает календарь на нужный день |
| `calendar_list` | `calendar_list [from=2026-12-01] [days=7] [limit=50] sec=<секция>` | читает события всех календарей телефона; нужно разрешение READ_CALENDAR |
| `pick_date` | `pick_date [date=..] sec=<секция>` | диалог даты → `#_pick_date` (гггг-мм-дд), `#_pick_day`, `#_pick_month`, `#_pick_year` |
| `pick_time` | `pick_time [time="09:30"] sec=<секция>` | диалог времени → `#_pick_time` (чч:мм), `#_pick_hour`, `#_pick_minute` |

`calendar_list` даёт `#_event_count` и массивы `#ev_title[] #ev_start[] #ev_end[] #ev_place[] #ev_line[]` (`#ev_line` = готовая строка «03.12. 09:30  Приём (Basel)»). Форматы даты: `2026-12-03`, `03.12.2026`, с временем `"2026-12-03 09:30"`.
Какой календарь главный, определяет настройка `#config_calendar` (own / system). Примеры: `07_12_calendar`, `07_13_my_meetings`, `07_15_my_day`.

## 5. Файл, фото, контакты, интернет  [код, не проверено]
| Команда | Синтаксис | Результат |
|---|---|---|
| `pick_file` | `pick_file [type=image\|pdf\|text\|audio\|video\|any] sec=<секция>` | выбранный файл копируется в `APPDIR/MYDATA/temp`; `#_pick_file` (имя), `#_pick_dir`, `#_pick_path`, `#_pick_size` (байты) |
| `take_photo` | `take_photo [name=NAME] [dir=DIRECTORY] sec=<секция>` | открывает камеру; фото `NAME.jpg` (по умолчанию `APPDIR/MYDATA/temp`, имя `photo_<дата>`); `#_photo_file`, `#_photo_dir`, `#_photo_path`, `#_photo_size`; разрешение не нужно (камера открывается как отдельное приложение) |
| `contacts_list` | `contacts_list [query=TEXT] [limit=50] sec=<секция>` | контакты с номером; `#_contact_count`, массивы `#ct_name[] #ct_phone[] #ct_line[]`; нужно разрешение READ_CONTACTS |
| `http_get` | `http_get url=URL [header="Name: value"] [timeout=20] [sec=<секция>]` | `#_http_status` (200 и т. д.), `#_http_body` (ответ, не больше 500000 знаков) |
| `http_post` | `http_post url=URL body="TEXT" [type=json\|form\|text] [header="Name: value"] [timeout=20] [sec=<секция>]` | то же |

Подробности:
- `http_*`: URL только `http://` или `https://`; `timeout` 1..120 секунд. Без `sec=` скрипт ждёт ответ (экран на это время «замирает»), с `sec=` не ждёт. При статусе не 2xx `#_device_result` = 0, текст «http: status NNN». Работает и в Windows.
- `take_photo`: папка должна быть внутри файлов приложения (так же, как у `share`: FileProvider `fila.baselscript.baselshare`).
- Если пользователь закрыл выбор файла или камеру: `#_device_result` = 0, `#_device_error` = `cancelled`.
Пример: `07_17_my_tools` (четыре кнопки: файл, фото, контакты, погода через `wttr.in`).

## 6a. Голос: `speak`  [код, не проверено]
| Команда | Синтаксис | Заметка |
|---|---|---|
| `speak` | `speak text="..." [lang=de\|en\|ru\|fr\|it\|es\|pt\|ja\|zh\|ko\|de-CH ...] [sec=<секция>]` | читает текст вслух встроенным голосом системы; без `lang=` язык устройства |
| `speak stop` | | останавливает речь |

- `sec=`: секция вызывается, когда речь закончилась. Новый `speak` прерывает предыдущий.
- Если голоса нужного языка нет: `#_device_result` = 0, `#_device_error` объясняет, где его установить (Android: настройки, синтез речи; Windows: настройки, речь).
- Работает и в Android, и в Windows. Старая форма `call speak=#text lang=DEU` (коды ENG, RUS, DEU, FRA, ITA, ESP, POR, JAP, CHI, KOR) остаётся.
- Пример: `07_19_talking_clock` (говорящие часы на немецком, английском, русском).

## 6. Рисование: `from=` / `to=`
В `draw` вместо `x1=.. y1=.. x2=.. y2=..` можно писать `from=x,y to=x,y`: `draw tile=line id=l1 from=40,175 to=760,175 c=#24415E sw=3`. Значения по умолчанию задаются один раз: `draw tile=property c=.. sw=.. fill=..`. Холст виртуальный (размер из `#config_width_virtual` / `#config_height_virtual`, по умолчанию 800x1280) и масштабируется под экран; для `tile=text` `y1` = **верх** текста. Пример: `05_26_draw_from_to`.

## Что ещё не сделано
QR-код / штрихкод и отпечаток пальца (биометрия): нужны пакеты NuGet.

## onerror_section (ошибки команд)

`http_get`, `http_post`, `pick_file`, `take_photo`, `contacts_list`: параметр `onerror_section=<секция>`. При ошибке запускается эта секция; в ней `#_error_command` (имя команды) и `#_error_message` (текст). Ошибка сразу (неверный url): секция выполняется сразу после команды, потом скрипт идёт дальше. Ошибка позже (нет сети, отмена): секция стартует как `sec=`. Без параметра: только `#_device_result` = 0. Тест: `17_14_test_onerror`.


=== ФАЙЛ L_DICTIONARY.md ===

# BaselScript: справочник. L. Тексты на разных языках: TEXTS и тексты приложения

Метки: **[код]** прочитано в исходниках (BaselScript.Core, 20.12.2026), **[запуск]** проверено запуском (Windows и Android, 19.–20.12.2026).
Версии приложения от 20.12.2026 и новее. Подробно: `reference/semantics/02_structure.md`, раздел 21.

## Главное правило: один текст, одно место
| Текст | Где он живёт |
|---|---|
| Тексты одного скрипта (заголовки, подсказки, вопросы) | блок `TEXTS ... END` в этом скрипте |
| Общие слова и сообщения интерпретатора (save, cancel, back, дни недели) | тексты приложения `system/texts/texts_XXX` |
| Данные, которые меняются при работе (категории, названия товаров) | база данных или файл приложения |

Никогда не писать `if #config_language == GER` с готовыми текстами в ветках и не делать секции языков, которые только присваивают тексты. [код]

## Блок TEXTS
```
TEXTS
    t_title   ENG="My places"  GER="Meine Orte"  RUS="Мои места"  ESP="Mis lugares"
    t_hint    ENG="Touch a place to see the direction"
              GER="Tippe auf einen Ort, um die Richtung zu sehen"
              RUS="Коснитесь места, чтобы увидеть направление"
    t_save    @|_save
    t_cancel  @|_cancel
END

SCENE=1 title=#t_title
```
- Одна строка на ключ: `ключ LANG="текст" LANG="текст" ...`. Ключ `[A-Za-z_][A-Za-z0-9_]*`, LANG — код языка (ENG, GER, RUS, ESP, BUL, UKR, ...). Текст в двойных кавычках, без `"` внутри.
- Строка, которая начинается с `LANG="..."`, продолжает ключ выше; ключ может стоять в строке один. Строки держать около 100 знаков.
- При загрузке скрипта каждый ключ становится обычной переменной: `t_title` → `#t_title`. Работает везде, где работает переменная: `text=#t_title`, `title=#t_title`, `message`, `"текст #(t_title)"`, `if`. [запуск]
- Язык: `#config_language`. Если языка в строке нет: английский, потом первый язык строки.
- `TEXTS language=#var` берёт язык из переменной (пустая = `#config_language`), `TEXTS language=GER` задаёт его жёстко.
- Значения ставятся заново при каждой загрузке скрипта (и после `call scene=`): ключам давать префикс `t_` и не присваивать им ничего.
- Блок лучше ставить до первой SCENE; можно и внутри сцены между блоками или в конце файла. Блоков может быть несколько, поздний ключ заменяет ранний. Блок кончается первой строкой `END`.
- `//`-комментарии и пустые строки внутри разрешены. Неверная строка, строка с текстом до первого ключа, ключ без текста — ошибка проверки.
- Старые версии приложения (до 19.12.2026) скрипт с TEXTS не принимают.

Рабочие примеры: `TEXTS_TEST.script`, `words.script`, `07_11_compass_my_places.script`, `22_2_habit_tracker.script`, `blood_pressure.script`.

## Ссылки на тексты приложения внутри TEXTS
`ключ @|_key_приложения` берёт текст из `system/texts` вместо своего перевода. Результат — та же переменная (`#t_save`).
- Общие слова (save, cancel, back, delete, edit, add, yes, no, next, search, settings, select, copy, file, name, date, value, sum, title, menu, help, start) не переводить заново, а ссылаться на них.
- Если смысл другой (в приложении `Anzahl`, а скрипту нужно `Menge`), текст остаётся в TEXTS.
- Ключа нет в текстах приложения — ошибка проверки. У ключа либо ссылка, либо свои тексты, не то и другое.

## Тексты приложения напрямую (без TEXTS)
| Запись | Результат для ключа `save` (немецкий) |
|---|---|
| `@|_save` | `Speichern` (первая буква большая) |
| `@save` | как в файле текстов |
| `@_save` | всё строчными |
| `@|save` | ВСЁ ЗАГЛАВНЫМИ |
| `$get_message(#config_language,"save")` | внутри выражений, `$concat`, `message` |

Числа и имена внутри текста: места `{1}`, `{2}`, значения после ключа:
```
message $get_message(#config_language,"file_restored",#file)
// system/texts/texts_ENG: file_restored=File {1} was restored
```
Сокращения `@...` значений не принимают. Так же работают `$get_message_lower`, `$get_message_upper`. [код]

## Как устроены тексты приложения
- Один файл на язык: `system/texts/texts_ENG`, `texts_GER`, `texts_RUS`, ... (сейчас 12 языков). Строка `ключ=текст`, `language_name=` — имя языка в списке. Новый язык — новый файл, без изменений движка и скриптов.
- Свои тексты пользователя: `MYDATA/system/texts/texts_XXX`, только изменённые строки; они важнее.
- Порядок поиска: нужный язык → английский → сам ключ.
- Строки с `//` — комментарии; `//-ключ=текст` — текст, который больше нигде не используется: такой ключ не брать.
- Новое общее слово добавляется во все файлы `system/texts`. Тексты одного скрипта туда не кладутся.
- `reload dictionary` читает файлы `system/texts` заново.
- Скрипт `_texts` показывает, чего не хватает, меняет тексты на ходу и добавляет язык с помощью ИИ-чата.

Функции [код]:
- `$get_languages(directory,file)` пишет `code;name;missing;`, возвращает число записей. Меню языков не писать вручную: LIST из `$get_languages`, см. `_setting_language.script`.
- `$get_messages(language,directory,file)` пишет `key;english;text;state;` (state: ok, own, missing).
- `$set_message(language,key,text)` сохраняет свой текст, `""` удаляет его; результат 1 или 0.
- `$get_language_task(code,name)` кладёт задание на перевод для ИИ в `#_language_task`, возвращает число текстов (не больше 300; 0 — нечего или неверный код).
- `$import_messages(code,name,directory,file)` проверяет ответ ИИ и сохраняет хорошие строки как свои тексты; `#_import_status` = ok, code, task или пусто; ещё `#_import_missing`, `#_import_wrong`, `#_import_unknown`, `#_import_keys`.

## Чего больше нет (никогда не генерировать)
- Файлы `system/_dictionary`, `MYDATA/system/_mydictionary`, `_dictionary_columns`, скрипт `_dictionary_support`, поле `#config_texts`, `reload file=_dictionary`. Их заменили TEXTS и `system/texts/texts_XXX` (20.12.2026).
- Не склеивать фразу из кусков (`"#(t1) #(n) #(t2)"`): одна строка TEXTS или ключ с `{1}`.
- Не сравнивать результат с `"?"`, чтобы узнать, есть ли ключ.


=== ФАЙЛ Z_CONTRACT.md ===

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
