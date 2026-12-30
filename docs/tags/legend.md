# \<legend>

グラフの凡例の、場所と見た目を決めます。凡例を消すときにも書きます。`<chart>` の中に書きます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <legend position="top"/>
    <bar header="data1"/>
    <bar header="data2"/>
  </chart>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| `position` | 場所。省略すると下 | `top`、`left`、`right` | いいえ | |
| `hidden` | 凡例を消す | `true` | いいえ | |
| `class` | 凡例の文字の見た目 | [文字のクラス](/attributes/class#text) | いいえ | `text-9` |

## メモ

- `<legend>` を書かなくても、凡例は下に出ます。グラフの種類や、列の数では変わりません。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <title>data1</title>
    <!-- 棒が1種類だけなので、凡例を消す -->
    <legend hidden="true"/>
    <bar header="data1"/>
  </chart>
</sheet>
```
