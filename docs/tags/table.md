# \<table>

表を表します。`address` のセルを左上にして、行と列を並べます。`<sheet>` の中に書きます。

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr><th>header1</th><th>header2</th></tr>
    <tr><td>cell1</td><td>cell2</td></tr>
  </table>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| [`address`](/attributes/address) | 左上のセル | [セルの番地](/attributes/values#cell)、[最終行からの番地](/attributes/address#below) | はい | `A1`、`A+2` |
| [`class`](/attributes/class) | 表の全部のセルの見た目 | [クラス](/attributes/class) | いいえ | `border` |
| [`name`](/attributes/name) | 表の全体に付ける名前。[`<chart>`](/tags/chart) の `data` に使える | [文字](/attributes/values#text) | いいえ | `table1` |

## 許可する内容

- 0個以上の [`<tr>`](/tags/tr)

## メモ

- `class` は、`<table>`、`<tr>`、`<td>` の順に付けます。同じ設定がぶつかると、内側のものになります。
- 列の幅は、中の文字に合わせて広がりません。[`<column>`](/tags/column) か [`w-20`](/attributes/class#size) で決めます。
- `<tr>` のセルの数がそろっていなくてもかまいません。表の列の数は、いちばん多い行に合わせます。
- `<tr>` が1つもないと、何も置きません。ログにも残しません。
- `<thead>` と `<tbody>` は書けません。中の行も読まずに、ログに残します。

## 例

```xml
<sheet name="sheet1">
  <table address="A1" class="border">
    <tr class="font-bold"><th>header1</th><th>header2</th></tr>
    <tr><td>cell1</td><td>cell2</td></tr>
  </table>
  <!-- 上の表の下に、1行空けて置く -->
  <table address="A+2">
    <tr><td>cell3</td><td>cell4</td></tr>
  </table>
</sheet>
```
