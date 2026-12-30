# \<row>

行の高さを決めます。`<sheet>` の `<head>` に書きます。

```xml
<sheet name="sheet1">
  <head>
    <row address="1" height="24"/>
  </head>
  …
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| [`address`](/attributes/address) | 高さを決める行 | [行の番地](/attributes/values#row) | はい | `1`、`3:5` |
| `height` | 高さ（ポイント）。`0` は、行を隠す | 0から409の[数](/attributes/values#number) | はい | `24` |

## メモ

- 書かない行は、文字の大きさと折り返しに合わせた高さになります。
- 結合したセルの文字には、高さが合いません（Excel の自動調整と同じです）。折り返す長い文字を書くときは、`<row>` で高さを決めます。
- 同じ行に2つあるときは、大きいほうを使います。セルの [`h-24`](/attributes/class#size) とも比べます。
- 行の番地が決まらない所では、`<row>` の代わりに `h-24` を使います。
- セルの中に書いた画像やグラフのほうが高いときは、そちらに合わせて広がります。
- 範囲の外の数や、数でないものは、使わずにログに残します。

## 例

```xml
<sheet name="sheet1">
  <head>
    <row address="1" height="30"/>
    <row address="2:3" height="24"/>
    <!-- 4行目を隠す -->
    <row address="4" height="0"/>
  </head>
  <table address="A1">
    <tr><td>cell1</td></tr>
    <tr><td>cell2</td></tr>
    <tr><td>cell3</td></tr>
    <tr><td>cell4</td></tr>
  </table>
</sheet>
```
