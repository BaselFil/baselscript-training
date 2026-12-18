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
