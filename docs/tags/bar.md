# \<bar>

グラフに棒を出します。棒にする列を、`<chart>` の中に1つずつ書きます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <bar header="data1"/>
    <bar header="data2"/>
  </chart>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| [`header`](/tags/chart#header) | 使う列の見出し | [文字](/attributes/values#text) | はい | `header2` |
| `axis` | [2つ目の目盛り](/tags/axis#second)を使う | `2` | いいえ | |
| `class` | 棒の色、枠の色 | `bg-[…]`、`border-[…]`（中は[色](/attributes/values#color)） | いいえ | `bg-[#DDEBF7]` |

## 許可する内容

- 1つの [`<label>`](/tags/label)（省略可）

## メモ

- 書いた順に、左から並びます。
- 横に伸ばす [`horizontal`](/tags/chart#horizontal) と、積み上げる [`stacked`](/tags/chart#stacked) は、`<chart>` に書きます。
- [`<line>`](/tags/line) と、1つのグラフに重ねられます。
- 2つ目の目盛りについては、[`<axis>`](/tags/axis#second) を参照してください。
- `class` を書かないときは、Excel の初めの色です。ほかのクラスは無視します。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <!-- 色と、数字を付ける -->
    <bar header="data1" class="bg-[#1F4E79]">
      <label/>
    </bar>
    <bar header="data2" class="bg-[#9BC2E6]"/>
  </chart>
</sheet>
```
