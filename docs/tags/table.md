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

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| [`address`](/attributes/address) | [セルの番地](/attributes/values#cell)、[最終行からの番地](/attributes/address#below) | `A1`、`A+2` | はい | 左上のセル |
| [`class`](/attributes/class) | [クラス](/attributes/class) | `border` | いいえ | 表の全部のセルの見た目 |
| [`name`](/attributes/name) | [文字](/attributes/values#text) | `table1` | いいえ | 表の全体に付ける名前。[`<chart>`](/tags/chart) の `data` に使える |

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
