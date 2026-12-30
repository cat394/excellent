# \<title>

グラフに題名を付けます。`<chart>` の中に書きます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <title>title1</title>
    <bar header="data1"/>
  </chart>
</sheet>
```

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| `class` | [文字のクラス](/attributes/class#text) | `text-14` | | 題名の見た目 |

## 許可する内容

- 文字

## メモ

- `<title>` がないときと、中が空のときは、題名を出しません。

## 例

大きさと色を付けます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <title class="text-20 font-bold text-[#C00000]">title1</title>
    <bar header="data1"/>
  </chart>
</sheet>
```
