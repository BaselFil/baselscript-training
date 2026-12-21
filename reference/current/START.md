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
