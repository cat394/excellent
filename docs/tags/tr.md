# \<tr>

表の行を表します。`<table>` のすぐ下に書きます。

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr class="font-bold"><th>header1</th><th>header2</th></tr>
    <tr><td>cell1</td><td>cell2</td></tr>
  </table>
</sheet>
```

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| [`class`](/attributes/class) | [クラス](/attributes/class) | `font-bold` | | 行の全部のセルの見た目 |
| [`filter`](#filter) | `true` | | | この行に ▼ を付け、下の行を絞り込めるようにする（Excel の「フィルター」） |

## 許可する内容

- 1つ以上の [`<th>`](/tags/th)、[`<td>`](/tags/td)

## メモ

- `<th>` と `<td>` のほかは、ログに残さずに読み飛ばします。
- 行の高さは、`class="h-24"` で決めます。書かなければ、Excel が文字に合わせます。

### filter {#filter}

- 絞り込むのは、`filter` を書いた行のすぐ下から、表の一番下の行までです。見出しが2行あるときは、下の行に書きます。
- 1つのシートに1つだけです。2つ書くと、先に書いたほうを使います。Excel が、シートに1つしか持てないためです。
- 行ごと隠れるので、表の横に置いたものも隠れます。合計は、表の上か、[`address="A+2"`](/attributes/address#below) で1行空けた下に置きます。
- 絞り込んだ行だけの合計は、`=SUBTOTAL(109,…)` です。
- データの行を `rowspan` で結合すると、正しく絞り込めません。Excel では、結合したセルの値が、一番上の行だけに入るためです。

## 例

絞り込める表と、見えている行だけの合計です。

```xml
<sheet name="sheet1">
  <cell address="B1" type="formula">=SUBTOTAL(109,B4:B6)</cell>
  <table address="A3">
    <tr filter="true"><th>header1</th><th>header2</th></tr>
    <tr><td>cell1</td><td type="number">10</td></tr>
    <tr><td>cell2</td><td type="number">20</td></tr>
    <tr><td>cell1</td><td type="number">30</td></tr>
  </table>
</sheet>
```
