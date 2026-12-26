# BaselScript: компактный справочник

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
