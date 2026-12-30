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
| [`address`](/attributes/address) | [セルの番地](/attributes/values#cell)、[`A+2` の形](/attributes/address#below) | `A1`、`A+2` | はい | 左上のセル |
| [`class`](/attributes/class) | [クラス](/attributes/class) | `border` | | 表の全部のセルの見た目 |
| [`name`](/attributes/name) | [文字](/attributes/values#text) | `table1` | | 表の全体に付ける名前。[`<chart>`](/tags/chart) の `data` に使える |

## 許可する内容

- 1つ以上の [`<tr>`](/tags/tr)

## メモ

- `class` は、`<table>`、`<tr>`、`<td>` の順に付けます。同じ設定がぶつかると、内側のものになります。
- `<thead>` と `<tbody>` は書けません。中の行も読まずに、ログに残します。
- `<tr>` のセルの数がそろっていなくてもかまいません。表の列の数は、いちばん多い行に合わせます。
- 列の幅は、中の文字に合わせて広がりません。[`<column>`](/tags/column) か [`w-20`](/attributes/class#size) で決めます。

## 例

リストの件数だけ行を作り、その下に合計を置きます。

```xml
<sheet name="sheet1">
  <table address="A1" class="border">
    <tr class="font-bold"><th>header1</th><th>header2</th></tr>
    {{#each items as item}}
    <tr><td>{{ item.name }}</td><td type="number">{{ item.value }}</td></tr>
    {{/each}}
  </table>
  <!-- 表のすぐ下 -->
  <table address="A+1">
    <tr><td>total</td><td type="formula-r1c1">=SUM(R2C:R[-1]C)</td></tr>
  </table>
</sheet>
```
