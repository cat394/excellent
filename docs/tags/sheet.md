# \<sheet>

シートです。`<book>` の中に書きます。

```xml
<sheet name="見積書" class="tab-[#C00000]">
  <head>
    <column address="A" width="14"/>
  </head>
  <cell address="A1">御見積書</cell>
  <table address="A3">…</table>
</sheet>
```

| 属性 | 決めること |
|---|---|
| `name` | シートの名前。省略できません |
| `class` | シート見出しの色（`tab-[#C00000]`）。ほかのクラスは無視します |

| 中に書くタグ | 書くもの |
|---|---|
| [`<head>`](/tags/head) | 列の幅、行の高さ、ウィンドウ枠の固定、印刷の設定 |
| [`<cell>`](/tags/cell) | 1つのセル |
| [`<table>`](/tags/table) | 表 |
| [`<img>`](/tags/img) | 画像 |
| [`<chart>`](/tags/chart) | グラフ |
