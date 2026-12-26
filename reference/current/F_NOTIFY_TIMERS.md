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
