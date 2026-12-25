# 08 - Functions / strings

Status: STRONGLY VERIFIED AT CATALOG LEVEL

Primary source:

- `language/functions.def`

## Universal call rule

```baselscript
#result=$function(...)
```

Function names are case-sensitive according to the current machine contract.

Prefer canonical names from `functions.def`.

## Strongly grounded string families

Examples include:

```text
string.concate / concate / concat
cont / contains
substr
lower
upper
string.replace / replace
string.length / length
starts_with
ends_with
string.trim
string.format
string.money
split_to_array
split_to_fields
substr_between
replace_between
```

Example:

```baselscript
#title="KEY #(c1) #(c2)"

if $contains(#scriptname,".script")==0
    #scriptname=$add_extention(#scriptname,".script")
endif
```

## Values inside a text (preferred to `$concat`)

Write `#(name)` inside a quoted text; it is replaced by the value of the variable:

```baselscript
#line="right: #(score) of #(total)"
message "file #(file_name) saved"
draw tile=text id="t#(k)" x1=20 y1=#y text="item #(names[#k])"
set id="t#(k)" text="done"
```

- Works in assignments, `message`, `trace`, `log` and in the parameters `id=`, `name=`, `text=`.
- An array element needs a simple index: `#(a[#i])` or `#(a[3])`. No calculation inside the brackets: compute it before.
- A plain `#name` inside quotes stays text.
- Not evaluated in `if`/`while` conditions, in `call sec=` and not for dictionary keys (`@key`): put the value into a variable first.
- A long text: end the line with `\`, or build it in steps: `#t="#(t) next part"`.
- Any Unicode sign can be typed directly. A code `U+231B` or `\u231B` also works in a text that has a `#(name)`: `"U+231B #(n) min"`.
- `$concat(...)` stays valid. Use it only for dictionary keys (`@key`), function calls, a text made only of `U+xxxx` codes, and signs such as `~semicolon` or `~quotes`.
  Its other names (`con`, `conc`, `concate`, `string.concate`) are old; do not use them in new scripts.

## Aliases

Aliases are accepted only when listed in `functions.def`.

Do not create aliases by analogy.

## Arity

Respect the exact machine arity:

```text
2
2|3
1..4
*..2
2..*
*
```

`*` means the parameter-count rule has not yet been migrated into the machine contract; it is not permission to pass arbitrary invented arguments.

## Corpus-only / unverified examples

Do not generate spellings absent from the current function definition, including historically observed forms such as:

```text
as_it_is
date.format
draw.tile_color
exist_in_array
math.cosinus
math.sinus
string.rgb
string.rgb_hex
txt
upper_substring
```

unless future runtime verification promotes them.

## Generation procedure

1. find the function in `functions.def`;
2. use canonical spelling if practical;
3. keep `$`;
4. respect arity;
5. check runtime requirement;
6. consult the routed semantic category for side effects;
7. classify missing spellings as unverified instead of guessing.
