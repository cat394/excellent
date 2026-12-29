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
  <series header="売上"/>
  <series header="経費"/>
</chart>
```

表の1列目が横軸に並び、`<series>` に書いた列が、それぞれ1組の棒になります。

| `<chart>` の属性 | 決めること |
|---|---|
| `data` | 使う表の `name` か、`A3:C5` のような範囲。省略できません |
| `stacked` | `true` で、縦棒と横棒を積み上げます |
| `transposed` | `true` で、[1行を1組にします](#transposed) |
| `width`、`height` | 幅と高さ（cm）。書かないほうは、Excel の初めの大きさ |

- `data` の表は、グラフと同じシートに置きます。見出しの行と列も入れます。
- 表の `name` を書くと、行数が変わる表でも、全部の行がグラフに入ります。合計の行は、[すぐ下（`A+1`）](/xml/below)に別の表で書けば、入りません。

## グラフに出す列（series） {#series}

出す列と、その種類や色を決めます。1つは必ず書きます。書いていない列は、グラフに出ません。

```xml
<chart address="G3" data="performance">
  <axis>万円</axis>
  <axis>利益率</axis>
  <series header="売上" class="bg-[#1F4E79]"/>
  <series header="利益率" type="line" axis="2" labels="value" class="border-[#C00000]"/>
</chart>
```

| 属性 | 決めること |
|---|---|
| `header` | 使う列の見出し。省略できません |
| `type` | `column`（縦棒） / `bar`（横棒） / `line`（折れ線） / `pie`（円）。書かなければ `column` |
| `labels` | グラフに出す数字。`value`（値） / `percent`（円グラフの割合） |
| `axis` | `2` で、[2つ目の目盛り](#axis)を使います |
| `class` | `bg-[…]` は棒の色、`border-[…]` は線の色。文字のクラスは、`labels` の数字に付きます |

- 縦棒と折れ線は、1つのグラフに重ねられます。
- 円グラフでは、`<series>` を1つだけ書きます。
- 横棒は、表の上の行が、グラフの下に来ます。Excel と同じです。

よく変わる見出しは、[`{{const}}`](/template/const) で名前を付けると、1か所を直すだけで済みます。

```xml
{{const rate = '利益率'}}
<th>{{ rate }}</th>
<series header="{{ rate }}" type="line" axis="2"/>
```

### 2つ目の目盛り {#axis}

万円と % のように、単位の違う数字を重ねるときに使います。上の例では、売上が1つ目、利益率が2つ目の目盛りです。

- `<axis>` は、書いた順に1つ目、2つ目の目盛りになります。2つ目だけを決めるときは、先に空の `<axis/>` を書きます。
- 1つ目は左、2つ目は右に出ます。横棒では、下と上です。目盛りが2つあるときは、`position` は使えません。

## 書く場所 {#place}

```xml
<cell address="A+2"><chart data="sales" height="8">…</chart></cell>
<chart address="E3" data="sales">…</chart>
```

| 書く場所 | 位置 |
|---|---|
| セルの中 | セルの左上。行の高さは、グラフに合わせて広がります |
| シートに直接 | `address` のセルの左上。行の高さは変わりません |

グラフの下に続けて書くときや、`<td>` でグラフを横に並べるときは、セルの中に書きます。表の横に置くときは、シートに直接書きます。

行の高さは409ポイント（約14.4cm）までです。`rowspan` のセルでは、行の高さが広がりません。

## 題名、目盛り、凡例 {#parts}

```xml
<chart address="E3" data="sales">
  <title class="text-14 font-bold">売上と経費</title>
  <axis class="text-10">万円</axis>
  <legend position="top"/>
  <series header="売上"/>
</chart>
```

| タグ | 書くもの | 属性 |
|---|---|---|
| `<title>` | 題名。書かなければ、出ません | `class` |
| `<axis>` | 数字の目盛りの単位 | `position`（`right` / `top`）、`class` |
| `<legend>` | 凡例。書かなくても、下に出ます | `position`（`top` / `left` / `right`）、`hidden`、`class` |

- `class` には、[文字のクラス](/xml/class#text)を書きます。`<axis>` では、単位と目盛りの数字に付きます。
- 目盛りを反対側に出すときは、縦棒と折れ線では `<axis position="right">`、横棒では `<axis position="top">` と書きます。
- 凡例を消すときは、`<legend hidden="true"/>` と書きます。

## 月が横に並ぶ表 {#transposed}

`transposed="true"` と書くと、1列ではなく、1行が1組になります。`<series>` の `header` には、行の見出しを書きます。

```xml
<table address="A3" name="stores">
  <tr><th>店</th><th>4月</th><th>5月</th></tr>
  <tr><td>東京店</td><td>820</td><td>860</td></tr>
  <tr><td>大阪店</td><td>510</td><td>530</td></tr>
</table>
<chart address="E3" transposed="true" data="stores">
  <series header="東京店" type="line"/>
  <series header="大阪店" type="line"/>
</chart>
```

右端に合計の列があるときは、`data="A3:C5"` のように、合計を除いた範囲を書きます。
