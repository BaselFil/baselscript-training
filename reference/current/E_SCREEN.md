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
