# グラフ（chart）

表から、グラフを作ります。

```xml
<table address="A3" name="sales">
  <tr><th>月</th><th>売上</th><th>経費</th></tr>
  <tr><td>4月</td><td>400</td><td>300</td></tr>
  <tr><td>5月</td><td>420</td><td>336</td></tr>
</table>

<chart address="E3" data="sales">
  <title>売上と経費</title>
  <axis>万円</axis>
  <bar header="売上"/>
  <bar header="経費"/>
</chart>
```

表の1列目が横軸に並び、`<bar>` に書いた列が棒になります。

| `<chart>` の属性 | 決めること |
|---|---|
| `address` | グラフを[置く場所](/chart/place) |
| `data` | 使う表の `name` か、`A3:C5` のような範囲。省略できません |
| `width`、`height` | 幅と高さ（cm）。書かないほうは、Excel の初めの大きさ |
| `horizontal` | `false`（書かないとき） / `true`。`true` で、[棒を横に伸ばします](/chart/bar#horizontal) |
| `stacked` | `false`（書かないとき） / `true`。`true` で、[棒を積み上げます](/chart/bar#stacked) |
| `reversed` | `false`（書かないとき） / `true`。`true` で、項目の並びを逆にします |
| `transposed` | `false`（書かないとき） / `true`。`true` で、表の[行と列を入れ替えて読みます](/chart/transposed) |

| `<chart>` の中に書くタグ | 書くもの |
|---|---|
| [`<bar>`、`<line>`](/chart/bar) | 棒と折れ線 |
| [`<pie>`](/chart/pie) | 円 |
| [`<axis>`](/chart/axis) | 数字の目盛りの単位 |
| [`<title>`、`<legend>`](/chart/title) | 題名と凡例 |

- `<bar>`、`<line>`、`<pie>` のどれかは、必ず書きます。
- `true` か `false` は、`stacked="{{ 積み上げる }}"` のように、データで切り替えられます。
- `data` の表は、グラフと同じシートに置きます。見出しの行と列も入れます。
- 表の `name` を書くと、行数が変わる表でも、全部の行がグラフに入ります。合計の行は、[すぐ下（`A+1`）](/xml/below)に別の表で書けば、入りません。
