<script setup>
import SalesChart from '../figures/SalesChart.vue'
import ReversedOrder from '../figures/ReversedOrder.vue'
import StackedBars from '../figures/StackedBars.vue'
import ReadDirection from '../figures/ReadDirection.vue'
</script>

# \<chart>

グラフです。表から作ります。セルの中か、`<sheet>` の中に書きます。

<div class="sample">

```xml
<chart address="E3" data="sales">
  <title>売上と経費</title>
  <axis>万円</axis>
  <bar header="売上"/>
  <bar header="経費"/>
</chart>
```

<SalesChart />

</div>

| 属性 | 決めること |
|---|---|
| `data` | 使う表の [`name`](/attributes/name) か、`A3:C5` のような範囲。省略できません |
| [`address`](/attributes/address#place) | 置く場所。セルの中に書くときは要りません |
| `width`、`height` | 幅と高さ（cm）。書かないほうは、Excel の初めの大きさ |
| [`horizontal`](#horizontal) | `true` で、棒を横に伸ばします |
| [`reversed`](#reversed) | `true` で、項目の並びを逆にします |
| [`stacked`](#stacked) | `true` で、棒を積み上げます |
| [`transposed`](#transposed) | `true` で、表の行と列を入れ替えて読みます |

| 中に書くタグ | 書くもの |
|---|---|
| [`<bar>`](/tags/bar)、[`<line>`](/tags/line)、[`<pie>`](/tags/pie) | 棒、折れ線、円。どれかは必ず書きます |
| [`<axis>`](/tags/axis) | 目盛りの単位 |
| [`<title>`](/tags/title) | 題名 |
| [`<legend>`](/tags/legend) | 凡例 |

- 表の1列目が横軸に並びます。`<bar>` などに書いていない列は、グラフに出ません。
- `data` の表は、グラフと同じシートに置きます。範囲で書くときは、見出しの行と列も入れます。
- 表の `name` を書くと、行数が変わる表でも、全部の行がグラフに入ります。合計の行は、[すぐ下（`A+1`）](/attributes/address#below)に別の表で書けば、入りません。
- `true` か `false` は、`stacked="{{ 積み上げる }}"` のように、データで切り替えられます。

## horizontal

```xml
<chart address="D3" data="reasons" horizontal="true" reversed="true">
  <bar header="人数"/>
</chart>
```

棒を横に伸ばします。`horizontal` だけだと、表の上の行が、グラフの下に来ます。

## reversed

項目の並びを逆にします。`horizontal` と一緒に書くと、表と同じ並びになります。

<ReversedOrder />

## stacked

```xml
<chart address="F3" data="utilities" stacked="true">
  <bar header="電気"/>
  <bar header="ガス"/>
  <bar header="水道"/>
</chart>
```

書いた順に、下から積み上げます。横棒では、左からです。

<StackedBars />

## transposed

グラフは、ふつう表を列ごとに読みます。`transposed="true"` と書くと、行ごとに読みます。

<ReadDirection />

同じ色のセルが、同じ色の棒になります。下線の付いた見出しは、横軸に並びます。

| `transposed` | `false`（書かないとき） | `true` |
|---|---|---|
| 同じ色の棒になるもの | 1列（4月、5月、6月） | 1行（東京店、大阪店） |
| 横軸に並ぶもの | 1列目（東京店、大阪店） | 1行目（4月、5月、6月） |
| `header` に書くもの | 列の見出し（`4月`） | 行の見出し（`東京店`） |

上の2つのグラフは、同じ表から、こう書いて作ります。

```xml
<table address="A3" name="stores">
  <tr><th>店</th><th>4月</th><th>5月</th><th>6月</th></tr>
  <tr><td>東京店</td><td>820</td><td>860</td><td>910</td></tr>
  <tr><td>大阪店</td><td>510</td><td>530</td><td>560</td></tr>
</table>

<!-- 列ごと -->
<chart address="F3" data="stores">
  <bar header="4月"/>
  <bar header="5月"/>
  <bar header="6月"/>
</chart>

<!-- 行ごと -->
<chart address="F20" data="stores" transposed="true">
  <bar header="東京店"/>
  <bar header="大阪店"/>
</chart>
```

右端に合計の列があると、行ごとに読んだときに、「合計」も横軸に並びます。`data="A3:D5"` のように、合計を除いた範囲を書きます。

## header

`<bar>`、`<line>`、`<pie>` の `header` は、表の見出しと同じ文字にします。よく変わる見出しは、[const](/template/const) で名前を付けると、1か所を直すだけで済みます。

```xml
{{const rate = '利益率'}}
<th>{{ rate }}</th>
<line header="{{ rate }}"/>
```
