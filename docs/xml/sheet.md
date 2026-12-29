# シートの設定（sheet）

シートの `<head>` に、列の幅、行の高さ、ウィンドウ枠の固定を書きます。

```xml
<sheet name="見積書" class="tab-[#C00000]">
  <head>
    <column address="A" width="14"/>
    <row address="1" height="24"/>
    <freeze address="A2"/>
  </head>
  …
</sheet>
```

| `<sheet>` の属性 | 決めること |
|---|---|
| `name` | シートの名前。省略できません |
| `class` | シート見出しの色（`tab-[#C00000]`）。ほかのクラスは無視します |

| `<head>` に書くタグ | 決めること |
|---|---|
| `<column address="A" width="14"/>` | 列の幅（文字数）。0で隠します |
| `<row address="1" height="24"/>` | 行の高さ（ポイント）。0で隠します |
| `<freeze address="A2"/>` | ウィンドウ枠の固定。そのセルより上と左が動かなくなります |
| `<print>` | [印刷の設定](/xml/print) |

行や列の番地が決まらない所では、[`h-24` と `w-14`](/xml/class#size) をセルに付けます。
