# \<sheet>

シートを表します。`<book>` か `<component>` の中に書きます。

```xml
<book>
  <sheet name="sheet1" class="tab-[#C00000]">
    <head>…</head>
    <cell address="A1">cell1</cell>
    <table address="A3">…</table>
  </sheet>
</book>
```

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| `name` | [文字](/attributes/values#text) | `sheet1` | はい | シートの名前 |
| `class` | `tab-[…]`（中は[色](/attributes/values#color)） | `tab-[#C00000]` | いいえ | シート見出しの色 |

## 許可する内容

- 1つの [`<head>`](/tags/head)（省略可）
- 0個以上の [`<cell>`](/tags/cell)、[`<table>`](/tags/table)、[`<img>`](/tags/img)、[`<chart>`](/tags/chart)

## メモ

- `<cell>` と `<table>` は、書いた順に書き込みます。重なったセルは、後に書いたほうになります。
- 画像とグラフは、書いた場所に関係なく、行の高さと列の幅が決まった後に置きます。
- `class` に書けるのは `tab-[…]` だけです。ほかのクラスは無視します。
- `name` がないとき、ほかのシートと同じとき、Excel がシート名として受け付けないとき（32文字以上、`/` や `?` など）は、ブックを作らずに中止します。
- 書けないタグは、使わずにログに残します。

## 例

```xml
<book>
  <sheet name="sheet1">
    <head>
      <column address="A:B" width="14"/>
    </head>
    <cell address="A1">cell1</cell>
    <table address="A3">
      <tr><th>header1</th><th>header2</th></tr>
      <tr><td>cell2</td><td>cell3</td></tr>
    </table>
  </sheet>
</book>
```
