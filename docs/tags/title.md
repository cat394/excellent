# \<title>

グラフにタイトルを付けます。`<chart>` の中に書きます。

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

| 属性 | 内容 | 値 | 必須 |
|---|---|---|---|
| `class` | タイトルの見た目 | [文字のクラス](/attributes/class#text) | いいえ |

## 許可する内容

- 文字

## メモ

- `<title>` がないときと、中が空のときは、タイトルを出しません。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <title class="text-20 font-bold text-[#C00000]">title1</title>
    <bar header="data1"/>
  </chart>
</sheet>
```
