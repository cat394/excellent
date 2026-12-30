# \<column>

列の幅を決めます。`<sheet>` の `<head>` に書きます。

```xml
<sheet name="sheet1">
  <head>
    <column address="A" width="14"/>
  </head>
  …
</sheet>
```

## 属性

| 属性 | 値 | 必須 | 内容 |
|---|---|---|---|
| `address` | `A`、`B:D` | はい | 列。`B:D` は、B 列から D 列まで |
| `width` | `0` から `255` | はい | 幅（標準の文字の数字が、何文字入るか）。`0` は、列を隠す |

## メモ

- 書かない列は、Excel の標準の幅です。中の文字に合わせて広がることはありません。
- 同じ列に2つあるときは、大きいほうを使います。セルの [`w-14`](/attributes/class#size) とも比べます。
- 列の番地が決まらない所では、`<column>` の代わりに `w-14` を使います。
- 範囲の外の数や、数でないものは、使わずにログに残します。

## 例

```xml
<sheet name="sheet1">
  <head>
    <column address="A" width="14"/>
    <column address="B:D" width="8"/>
    <!-- E 列を隠す -->
    <column address="E" width="0"/>
  </head>
  <table address="A1">
    <tr>
      <td>cell1</td>
      <td>cell2</td>
      <td>cell3</td>
      <td>cell4</td>
      <td>cell5</td>
    </tr>
  </table>
</sheet>
```
