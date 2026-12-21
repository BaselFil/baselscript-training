## Semantic lookup before refusal

A `.def` entry is a contract for name, aliases, arity, and runtime requirement. It is not a complete
description of all semantic effects.

Before answering that BaselScript cannot perform a requested operation:

1. identify the matching task route
2. read the routed `reference/semantics/*.md` file(s)
3. inspect the current `.def`
4. check documented system/output variables and side effects
5. check whether CURRENT primitives can be composed into the requested result
6. use confirmed real-script/runtime patterns when available

Do not equate:

```text
"no dedicated one-step function"
```

with:

```text
"unsupported in BaselScript"
```

Example: current weekday text is available through `#_current_weekday_name` after `$date()`, even
though there is no separate function named `weekday_name`.

# BaselScript Generation Rules

## Goal

Generate BaselScript that matches the current interpreter, validator, and verified language definitions.

## Mandatory rules

1. Use only CURRENT syntax unless the user explicitly requests LEGACY or experimental syntax.
2. Do not invent commands, parameters, blocks, functions, conditions, or closing keywords.
3. Check the routed `.def` files before using unfamiliar syntax; load `baselscript-language.json` only when the manifest routes it or full machine-contract validation is required.
4. Prefer regression-confirmed behavior over examples from old documentation.
5. If two sources disagree, apply the source authority defined in `reference/AI_CONTEXT.md`.
6. If syntax cannot be confirmed, state that it is unverified instead of guessing.
7. Preserve existing working syntax when modifying a script. Change only what is necessary.


## Reference loading scope

Do not require or load the entire BaselScript reference by default.

For each task:

1. read `reference/manifest.json`;
2. load every file in `baseline_required`;
3. classify all matching `task_routes`;
4. apply relevant `route_expansion_rules`;
5. load the union of those files only.

Load `reference/language/baselscript-language.json` only for a route that explicitly requires it,
for exact machine-wide validation, or when the smaller routed contract cannot resolve an unfamiliar
construct.

## Minimal complete generation

Generate the smallest complete BaselScript solution that satisfies the user's request.

Do not add unrelated features such as edit, delete, search, sorting, autosave, database support,
navigation, or additional screens unless the user requests them.

Do not target or advertise an arbitrary source-code line count. Code length must follow from the
required functionality.


## Canonical current spellings for generated code

When more than one historical spelling is accepted, generate the current canonical form below.
Preserve a different accepted spelling when modifying an existing verified script unless the user
asks for modernization.

```text
FORM/DIALOG input variable binding:  id=#variable
structured file declaration:         file name=<file> record=(...)
static LIST file source:             tile=file name=<file>
static LIST activation:              call list=<name>
FORM activation:                     draw form=<name>
```

For a runtime-created LIST, `create tile=file id=<file>` is regression-confirmed and remains the
canonical dynamic form.

For `write_record`, assign the variables declared in `record=(...)` and then call:

```baselscript
write_record file=<file>
```

Add `dir=` / other documented file options only when needed. Do not generate `values=(...)` or
`fields=(...)` for `write_record`.

## Texts in several languages

Texts of a script in several languages go into one `TEXTS ... END` block (`reference/current/L_DICTIONARY.md`,
`reference/semantics/02_structure.md` section 21), not into `if #config_language == ...` branches and not into
new keys of `system/texts`. Common words (save, cancel, back) are not translated again: refer to the app texts,
`t_save @|_save`. Never generate `_dictionary`, `_mydictionary`, `_dictionary_columns` or `#config_texts`: they no longer exist.
Scripts with TEXTS need an app version from 20.12.2026 or later.

## Explicit non-generation list

Note (2026-12-18): this list is outdated. By the Android code, `vibrate` and `mail` DO exist (see reference/current/Z_CONTRACT.md); `open`, `grid`, `pdf`, `db_current`, `db_path`, `db_exists` were not found in the Android code and stay forbidden. Where this list and Z_CONTRACT.md differ, Z_CONTRACT.md wins.

The following standalone names are not part of the current action contract and must not be generated:

```text
db_current
db_path
db_exists
open
grid
pdf
mail
vibrate
```

Use `select` rather than `open` for the current file-picker workflow.

## Script formatting

Use compact formatting.

Prefer a single line when a BaselScript statement is approximately 100 characters or shorter.

Use `\` for line continuation when a statement becomes longer than approximately 100 characters.

Do not split short `tile`, `call`, `draw`, `read`, or similar statements unnecessarily.

When wrapping a statement, split it by logical parameter groups.

Example:

```baselscript
tile=button x=20 y=280 w=220 text="Send" sec=send
```

Longer statements may be wrapped:

```baselscript
tile=input id=#prompt x=20 y=80 w=1160 h=180 \
    multiline=1 text=#prompt
```

Prefer:

```baselscript
SCENE=1 title="Example"

// Initialize the scene
SECTION init
    trace "START"
END

END SCENE
```

Avoid decorative separator comments or oversized banners.

Comments should normally be short English `//` comments placed above SECTIONs or major logical parts.


## Orientation and layout

For FORM and LIST layout, use the current system orientation variable:

```baselscript
#_orientation
```

Confirmed values are:

```text
portrait
landscape
```

Do not use `#direction`, `#_direction`, or `form.id` to determine screen orientation.

If generated layout depends on available width, check `#_orientation` first.

If the FORM width is explicitly defined, validate the layout against that width.

If the FORM width is not defined, do not assume a single orientation.

If the intended orientation or available width affects the generated layout, ask the user to clarify
the intended orientation or FORM width before generating the final layout.

Do not silently choose `portrait` or `landscape`, and do not treat a layout that fits only one
orientation as generally valid unless that orientation has been explicitly established.

Only validate both orientations when the user explicitly requests an adaptive layout that must work
in both `portrait` and `landscape`.

For landscape layout, use a working width of 1200 px unless a more specific current FORM/layout
definition overrides it.

Example:

```baselscript
if #_orientation == "landscape"
    #max_width=1200
endif
```

When generating a LIST with several `col` items in the same `row`, calculate that row's total width
against the applicable FORM/orientation width. If the FORM width or intended orientation is not
defined and the result depends on it, ask the user to clarify before finalizing the layout.

Example:

```baselscript
tile=item row=1 col=1 text=#first_name w=330
tile=item row=1 col=2 text=#last_name w=330
tile=item row=1 col=3 text=#city w=330
```

Here the item width total is 990 px, so it fits within a 1200 px landscape working width.

Do not assume that all LIST rows have the same number of columns. `row`/`col` describes the local
layout of one record, and each row may have a different column structure.

## Paths

For generated downloadable artifacts, use logical `download/` when a download location is required.

Do not hardcode a user's operating-system-specific Downloads path unless explicitly requested.

For user scripts, the common logical destination is:

```text
APPDIR/MYDATA/script
```

## File import workflow

For importing a generated `.script`, prefer the current standalone `select` workflow:

```baselscript
select
```

After successful selection:

- `#_SELECTED_FILE` contains the selected file name.
- `#_SELECTED_DIRECTORY` contains the directory from which BaselScript can access the selected file.

The current system import script is:

```text
_import_script.script
```

Do not replace this with an older directory-browser workflow unless the user explicitly asks for the legacy example.

## Control flow

Nested `IF` is supported.

Use:

```baselscript
if ...
    ...
elseif ...
    ...
else
    ...
endif
```

Use the current loop constructs only in verified form:

- `FOR`
- `WHILE`
- `FOREACH`
- `BREAK`
- `CONTINUE`

Do not invent closing syntax absent from the current definitions.

## Testing and validation

When producing tests:

- Positive tests should use real confirmed syntax.
- Negative tests should change exactly one thing.
- Keep parser, validator, and runtime failures conceptually separate.
- Do not label something PASS without observed evidence.

Useful metadata:

```baselscript
// TEST: ...
// CHECK: ...
// EXPECT: ...
```

## Uncertain cases

If a construct is absent from the current definitions and regression evidence, classify it as unverified.

Never convert uncertainty into invented BaselScript syntax.
