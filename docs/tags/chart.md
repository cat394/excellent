<script setup>
import BasicChart from '../figures/BasicChart.vue'
import ReversedOrder from '../figures/ReversedOrder.vue'
import StackedBars from '../figures/StackedBars.vue'
import ReadDirection from '../figures/ReadDirection.vue'
</script>

# \<chart>

表からグラフを作ります。`<sheet>` に直接書くか、`<cell>`、`<th>`、`<td>` の中に書きます。

<div class="sample">

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">
    …
  </table>
  <chart address="E3" data="table1">
    <title>title1</title>
    <axis>unit1</axis>
    <bar header="data1"/>
    <bar header="data2"/>
  </chart>
</sheet>
```

<BasicChart />

</div>

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| `data` | 表の [`name`](/attributes/name)、[範囲](/attributes/values#range) | `table1`、`A3:C6` | はい | グラフにする表。範囲で書くときは、見出しの行と列も入れる |
| [`address`](/attributes/address#place) | [セルの番地](/attributes/values#cell)、[`A+2` の形](/attributes/address#below) | `E3`、`A+2` | シートに直接書くとき | 左上を合わせるセル |
| `width` | [数](/attributes/values#number)（cm） | `12` | | 幅。省略すると、Excel の初めの大きさ |
| `height` | [数](/attributes/values#number)（cm） | `7.5` | | 高さ。省略すると、Excel の初めの大きさ |
| [`horizontal`](#horizontal) | `true` | | | 棒を横に伸ばす |
| [`reversed`](#reversed) | `true` | | | 項目の並びを逆にする |
| [`stacked`](#stacked) | `true` | | | 棒を積み上げる |
| [`transposed`](#transposed) | `true` | | | 表の行と列を入れ替えて読む |

## 許可する内容

- 1つ以上の [`<bar>`](/tags/bar)、[`<line>`](/tags/line)、[`<pie>`](/tags/pie)
- 2つまでの [`<axis>`](/tags/axis)（省略可）
- 1つの [`<title>`](/tags/title)（省略可）
- 1つの [`<legend>`](/tags/legend)（省略可）

## メモ

- 表の1列目が横軸に並びます。`<bar>` などに書いていない列は、グラフに出ません。
- `data` の表は、グラフと同じシートに置きます。
- 表の `name` を書くと、行数が変わる表でも、全部の行がグラフに入ります。合計の行は、[すぐ下（`A+1`）](/attributes/address#below)に別の表で書けば、入りません。
- 横棒と縦棒は、1つのグラフに混ぜられません。`horizontal` と `stacked` は、`<chart>` の全部の `<bar>` に付きます。
- セルの中に書くと、行の高さがグラフに合わせて広がります（409ポイントまで）。`rowspan` のセルでは広がりません。
- `data` の表がないとき、`<bar>`、`<line>`、`<pie>` が1つもないとき、`header` の見出しが表にないときは、グラフを置かずにログに残します。

### header {#header}

- `<bar>`、`<line>`、`<pie>` の `header` は、表の見出しと同じ文字にします。
- よく変わる見出しは、[const](/template/const) で名前を付けると、1か所を直すだけで済みます。

```xml
{{const header1 = 'data1'}}
<sheet name="sheet1">
  <table address="A3" name="table1">
    <tr><th>item</th><th>{{ header1 }}</th></tr>
    …
  </table>
  <chart address="D3" data="table1">
    <bar header="{{ header1 }}"/>
  </chart>
</sheet>
```

## 例

### horizontal {#horizontal}

棒を横に伸ばします。`horizontal` だけだと、表の上の行が、グラフの下に来ます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="D3" data="table1" horizontal="true" reversed="true">
    <bar header="data1"/>
  </chart>
</sheet>
```

### reversed {#reversed}

項目の並びを逆にします。`horizontal` と一緒に書くと、表と同じ並びになります。

<ReversedOrder />

### stacked {#stacked}

書いた順に、下から積み上げます。横棒では、左からです。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="F3" data="table1" stacked="true">
    <bar header="data1"/>
    <bar header="data2"/>
    <bar header="data3"/>
  </chart>
</sheet>
```

<StackedBars />

### transposed {#transposed}

グラフは、ふつう表を列ごとに読みます。`transposed="true"` と書くと、行ごとに読みます。同じ色のセルが、同じ色の棒になります。下線の付いた見出しは、横軸に並びます。

<ReadDirection />

| `transposed` | `false`（書かないとき） | `true` |
|---|---|---|
| 同じ色の棒になるもの | 1列（data1、data2、data3） | 1行（item1、item2） |
| 横軸に並ぶもの | 1列目（item1、item2） | 1行目（data1、data2、data3） |
| `header` に書くもの | 列の見出し（`data1`） | 行の見出し（`item1`） |

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">
    <tr><th>item</th><th>data1</th><th>data2</th><th>data3</th></tr>
    <tr><td>item1</td><td>20</td><td>25</td><td>30</td></tr>
    <tr><td>item2</td><td>10</td><td>15</td><td>5</td></tr>
  </table>

  <!-- 列ごと -->
  <chart address="F3" data="table1">
    <bar header="data1"/>
    <bar header="data2"/>
    <bar header="data3"/>
  </chart>

  <!-- 行ごと -->
  <chart address="F20" data="table1" transposed="true">
    <bar header="item1"/>
    <bar header="item2"/>
  </chart>
</sheet>
```

右端に合計の列があると、行ごとに読んだときに、合計も横軸に並びます。`data="A3:D5"` のように、合計を除いた範囲を書きます。
