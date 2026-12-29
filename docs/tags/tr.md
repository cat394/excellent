# \<tr>

表の行です。`<table>` のすぐ下に書きます。

```xml
<table address="A1">
  <tr filter="true" class="font-bold"><th>課題</th><th>担当</th></tr>
  <tr><td>設計</td><td>佐藤</td></tr>
</table>
```

| 属性 | 決めること |
|---|---|
| [`class`](/attributes/class) | 行の全部のセルの見た目 |
| [`filter`](#filter) | `true` で、行の全部の列に ▼ を付けます |

中には、[`<th>`](/tags/th) と [`<td>`](/tags/td) を書きます。

## filter

Excel の「フィルター」です。見出しの行に書きます。

- 絞り込むのは、表の一番下の行までです。
- 1つのシートに1つだけです。2つ書いたときは、最初のものを使います。
- 見出しが2行あるときは、下の行に書きます。
- 隠れる行の横に置いたものも隠れます。合計は、表の上か、[`address="A+2"`](/attributes/address#below) で1行空けた下に置きます。
- 絞り込んだ行だけの合計は、`=SUBTOTAL(109,…)` です。

> [!NOTE] メモ
> データの行を `rowspan` で結合すると、正しく絞り込めません。Excel では、結合したセルの値が、一番上の行だけに入るためです。
