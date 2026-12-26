# BaselScript AI Reference Changelog

Record AI-relevant reference changes here.

For each version:

```text
## <reference_version>

Changed:
- <path>

Behavioral effect:
- <what an AI must do differently>

Reason:
- runtime verification / validator correction / documentation clarification
```

A runtime-tested correction is not part of the public reference until it is written
into the authoritative routed semantic file. Chat history alone is not the reference.

## 2026-12-26 figures, charts, forms

Changed:
- reference/current/M_RULES.md (rule 52)

Behavioral effect:
- `draw tile=` without `id=` is drawn (before: silently nothing). Give an `id=` only if the figure is changed later with `set id=`; the validator reports `set id=` with a name that no element has (exact spelling, capital letters matter; silent if names are built at run time or the script has a chart).
- Arrays for `CHART_BIND` end with `_array`.
- A form name is unique in the whole script, not only in its scene.
- `sec=` of a circle is called on Android, too.

Reason:
- engine change and runtime verification on Windows and Android

## 2026-12-26 set with variable name and functions, array text

Changed:
- reference/current/M_RULES.md (rules 48, 51)

Behavioral effect:
- `set id=#j` and functions inside a formula (`x1=#cx+$math.sin(#a)*#r`) work in `set` and `draw tile=`.
- Bold text in `draw` is `sty=bold`, never `weight=bold`.
- `#t=#list[#i]` takes the text as it is, it is no longer calculated.

Reason:
- engine change and runtime verification on Windows and Android

## 2026-12-26 one set command, last element

Changed:
- current/M_RULES.md (rules 48-50)

Behavioral effect:
- Move and change an element with one `set id=... x1=... y1=... c=...`; no function inside a formula there.
- A loop over n elements ends with to=#n, not to=#n-1.

Reason:
- runtime verification while 12 scripts were shortened

## 2026-12-26 battery on a PC

Changed:
- current/K_DEVICE.md

Behavioral effect:
- `get_battery` on a Windows PC without a battery returns 100 and charging=1 (before: empty values and an error).

Reason:
- engine change and runtime verification (Windows)

## 2026-12-26 dictionary words inside a text

Changed:
- current/I_FUNCTIONS.md, current/M_RULES.md (rule 35)

Behavioral effect:
- Write `"#(@|_result): #(n)"` instead of `$concat(@|_result,": ",#n)`; signs: `#(~quotes)`, `#(~newline)`.
- `;` inside quotes stays `;` in the stored value (before: an internal sign), so `$string.replace(#x,";"," ")` works.

Reason:
- engine change and runtime verification (Windows, Android emulator)

## 2026-12-26 reminders, current time

Changed:
- current/M_RULES.md (rules 42-47), current/F_NOTIFY_TIMERS.md

Behavioral effect:
- `#_current_date_time` is always the present moment; `$date()` is no longer needed before it.
- A reminder app really plans notifications (mode=exact) and offers "remind again later"; the screen shows no technical details.
- Element ids start with a letter; a variable with a composed name is read with `$value($value(#n))`.

Reason:
- engine change and runtime verification (Windows, Android emulator)

## 2026-12-26 loops, menus, arrays

Changed:
- current/M_RULES.md (rules 37-41)

Behavioral effect:
- The section of a loop is written below the loop; several buttons share one section; names in loops are "p#(index)".

Reason:
- runtime verification while 22 scripts were shortened

## 2026-12-26 short writing

Changed:
- current/M_RULES.md (rule 36)

Behavioral effect:
- Repeated blocks become array + for, repeated attributes go into draw tile=property.

## 2026-12-26 $bearing, $distance

Changed:
- current/I_FUNCTIONS.md, current/BASELSCRIPT_REFERENCE.md
- language/functions.def, language/baselscript-language.json (now the same as the engine), language/actions.def (edit_file)

Behavioral effect:
- Direction between two places: `$bearing(lat1,lon1,lat2,lon2,0)`; distance: `$distance(lat1,lon1,lat2,lon2,"m",0)`. No own sin/cos formulas.

Reason:
- new engine function, verified with 70 points

## 2026-12-26 get_location follow=1

Changed:
- current/F_NOTIFY_TIMERS.md, current/Z_CONTRACT.md, language/actions.def, language/baselscript-language.json

Behavioral effect:
- An app that shows the way or the distance while walking uses `get_location sec=... follow=1`; without it the position comes only once.

## 2026-12-25 values inside a text

Changed:
- current/I_FUNCTIONS.md, E_SCREEN.md, D_FLOW.md, L_DICTIONARY.md
- semantics/08_functions_strings.md (new section), 01, 02, 20, 21 (examples)

Behavioral effect:
- Write `"text #(name)"` instead of `$concat("text ",#name)`: assignments, `message`, `trace`, `log`, `id=`, `name=`, `text=`.
- `$concat` stays only for `@key`, function calls, a text only of `U+xxxx` codes, `~semicolon`, `~quotes`. Do not use `con`, `conc`, `concate`.
- Not in conditions and not in `call sec=`.

Reason:
- runtime verification on Windows and Android (engines of 25.12.2026)
## 2026-12-19 TEXTS

Changed:
- semantics/02_structure.md (section 2 note, new section 21)
- generation_rules.md (rule 8)

Behavioral effect:
- Generate `TEXTS ... END` for multilingual script texts; keys become variables (`t_won` -> `#t_won`).
- `TEXTS language=#var` takes the language from a variable.
- Scripts with TEXTS need an app version from 19.12.2026 or later.

Reason:
- new language construct in the shared core (BaselScript.Core/ScriptTexts.cs)

## 2026-12-19 TEXTS line continuation

Changed:
- semantics/02_structure.md (section 21)

Behavioral effect:
- A TEXTS line that starts with LANG="..." continues the key above; a key may stand alone.
- Wrap TEXTS entries longer than about 100 characters.

Reason:
- readability of long texts

## 2026-12-19 edit_file

Changed:
- semantics/18_platform.md (section "Editing a file in another editor")

Behavioral effect:
- `edit_file file= dir= sec=` opens a text file in another editor; `#_edit_changed` tells whether it was changed.

Reason:
- new action in both engines (actions.def)

## 2026-12-19 chart texts from variables

Changed:
- semantics/14_charts.md (section "Texts from variables (TEXTS)")

Behavioral effect:
- Series names in `record=(#col:#name)` and items of CHART_LABELS_FROM_ARRAY may be variables.

Reason:
- new in both engines; needed for multilingual charts

## 2026-12-20 TEXTS references, one text - one place

Changed:
- semantics/02_structure.md (section 21)
- generation_rules.md (rule 8)

Behavioral effect:
- `t_save @|_save` inside TEXTS takes the text from the dictionary; a missing key is a validation error.
- Dictionary = texts of the interpreter and common words, TEXTS = texts of one script,
  database = data only.

Reason:
- the same words were translated several times and differently

## 2026-12-20 Texts in files, parallel to the dictionary

Changed:
- semantics/02_structure.md (section 21)

Behavioral effect:
- `#config_texts=files` takes the texts from `system/texts/texts_XXX`; default `old` = `_dictionary`, unchanged.
- new functions `$get_languages`, `$get_messages`, `$set_message`; new screen `_texts`.

Reason:
- the dictionary has ten fixed columns; a new language should only need a new file

## 2026-12-20 Texts in files are the only source

Changed:
- semantics/02_structure.md (section 21), semantics/16_script_meta.md, generation_rules.md (rule 8)

Behavioral effect:
- `_dictionary`, `_mydictionary` and `#config_texts` are gone; `$get_message`, `@|_key` and references in
  TEXTS are written as before and read `system/texts/texts_XXX`.
- new functions `$get_language_task`, `$import_messages`; new language UKR.
- new language BUL (Bulgarian, file system/texts/texts_BUL); `speak lang=XXX` knows every language that has a file texts_XXX (line language_locale).
- `_language` and `_setting_language` show every language that has a file.

Reason:
- every word had to be kept in two places

## 2026-12-20 Unused texts marked

Changed:
- semantics/02_structure.md (section 21)

Behavioral effect:
- 127 texts in `system/texts` are marked `//-key=text` and no longer available; a new language needs 712 texts.
- keys renamed: `filenotfound` -> `file_not_found`, `time of solution` -> `time_of_solution`.

Reason:
- no script and no engine code uses them

## 2026-12-21 TEXTS in the main reference

Changed:
- BASELSCRIPT_REFERENCE.md (FOR_AI and FOR_AI/reference): new section "Texte in mehreren Sprachen: TEXTS"
  before "Befehle"

Behavioral effect:
- an AI that reads only the main reference now knows TEXTS and uses it for every multilingual script.

Reason:
- TEXTS was only in semantics/02_structure.md; an AI given the main reference said it does not exist

## 2026-12-20 Download examples work again

Changed:
- scripts 04_1_download_image, 04_2_download_music, 04_3_download_flags, 04_4_download_csv_stream
- Android engine: `download ... stream=csv` (scene1.cs, DownloadCsvFromServer)

Behavioral effect:
- the four examples are working scripts again; their files are on https://www.baselscript.de/example_files/
  (picture.png, music.mp3, capitals.csv, flags/<name>.png for the first 10 countries of example_countries).
- many downloads one after another: start the next one from a timer when the last one is done
  (see 04_3), not with `call sec=` from inside download_done.
- Android: `download ... stream=csv` no longer freezes the app; it needs an https address.

Reason:
- the old developer server is switched off; on Android stream=csv waited for itself on the UI thread
