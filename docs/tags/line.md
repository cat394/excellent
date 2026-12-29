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

| 属性 | 値 | 必須 | 内容 |
|---|---|---|---|
| [`header`](/tags/chart#header) | 文字 | はい | 使う列の見出し |
| `axis` | `2` | | [2つ目の目盛り](/tags/axis#second)を使う |
| `class` | `border-[…]` | | 線の色 |

## 中に書くタグ

| タグ | 内容 |
|---|---|
| [`<label>`](/tags/label) | 折れ線に数字を出す |

## メモ

- [`<bar>`](/tags/bar) と、1つのグラフに重ねられます。
- 折れ線は、`<chart>` に `stacked="true"` と書いても積み上がりません。
- `class` を書かないときは、Excel の初めの色です。

## 例

棒に折れ線を重ねます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <bar header="data1"/>
    <line header="data2" class="border-[#C00000]"/>
  </chart>
</sheet>
```
