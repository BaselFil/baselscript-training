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
