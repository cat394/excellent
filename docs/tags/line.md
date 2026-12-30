# \<line>

グラフに折れ線を出します。折れ線にする列を、`<chart>` の中に1つずつ書きます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <line header="data1"/>
    <line header="data2"/>
  </chart>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| [`header`](/tags/chart#header) | 使う列の見出し | [文字](/attributes/values#text) | はい | `header2` |
| `axis` | [2つ目の目盛り](/tags/axis#second)を使う | `2` | いいえ | |
| `class` | 線の色 | `border-[…]`（中は[色](/attributes/values#color)） | いいえ | `border-[#C00000]` |

## 許可する内容

- 1つの [`<label>`](/tags/label)（省略可）

## メモ

- [`<bar>`](/tags/bar) と、1つのグラフに重ねられます。
- 2つ目の目盛りについては、[`<axis>`](/tags/axis#second) を参照してください。
- `class` を書かないときは、Excel の初めの色です。ほかのクラスは無視します。
- 折れ線は、`<chart>` に `stacked="true"` と書いても積み上がりません。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <bar header="data1"/>
    <!-- 棒に重ねる -->
    <line header="data2" class="border-[#C00000]"/>
  </chart>
</sheet>
```
