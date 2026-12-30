<script setup>
import BasicChart from '../figures/BasicChart.vue'
import ReversedOrder from '../figures/ReversedOrder.vue'
import StackedBars from '../figures/StackedBars.vue'
import ReadDirection from '../figures/ReadDirection.vue'
</script>

# \<chart>

表からグラフを作ります。`<sheet>` に直接書くか、`<cell>`、`<th>`、`<td>` の中に書きます。グラフだけのシートは、[`<sheet type="chart">`](/tags/sheet#chart) を参照してください。

<div class="sample">

```xml
<sheet name="sheet1">
  <table address="A3"
         name="table1">
    …
  </table>
  <chart address="E3"
         data="table1">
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

| 属性 | 内容 | 値 | 必須 |
|---|---|---|---|
| [`data`](#data) | グラフにする表。範囲で書くときは、見出しの行と列も入れる | 表の [`name`](/attributes/name)、[範囲](/attributes/values#range) | はい |
| [`address`](/attributes/address#place) | 左上を合わせるセル | [セルの番地](/attributes/values#cell)、[最終行からの番地](/attributes/address#below) | 場合による |
| `width` | 幅。省略すると、Excel の初めの大きさ | [数](/attributes/values#number)（cm） | いいえ |
| `height` | 高さ。省略すると、Excel の初めの大きさ | [数](/attributes/values#number)（cm） | いいえ |
| [`horizontal`](#horizontal) | 棒を横に伸ばす | `true` | いいえ |
| [`reversed`](#reversed) | 項目の並びを逆にする | `true` | いいえ |
| [`stacked`](#stacked) | 棒を積み上げる | `true` | いいえ |
| [`transposed`](#transposed) | 表の行と列を入れ替えて読む | `true` | いいえ |

`address` は、シートに直接書くときに必須です。グラフシートでは使いません。

### data {#data}

| 書き方 | 使う表 |
|---|---|
| `data="table1"` | 同じシートの、`name` が table1 の表 |
| `data="A3:D5"` | 同じシートの範囲 |
| `data="sheet2!table1"` | sheet2 の、`name` が table1 の表 |
| `data="sheet2!A3:D5"` | sheet2 の範囲 |

シートの名前に空白や記号があるときは、Excel の式と同じく `'` で囲みます（`data="'sheet 2'!table1"`）。後ろに書いたシートの表も使えます。

### horizontal {#horizontal}

棒を横に伸ばします。これだけだと、表の上の行が、グラフの下に来ます。

### reversed {#reversed}

項目の並びを逆にします。`horizontal` と一緒に書くと、表と同じ並びになります。

<ReversedOrder />

### stacked {#stacked}

書いた順に、下から積み上げます。横棒では、左からです。

<StackedBars />

### transposed {#transposed}

グラフは、ふつう表を列ごとに読みます。`transposed="true"` と書くと、行ごとに読みます。同じ色のセルが、同じ色の棒になります。下線の付いた見出しは、横軸に並びます。

<ReadDirection />

| `transposed` | `false`（書かないとき） | `true` |
|---|---|---|
| 同じ色の棒になるもの | 1列（data1、data2、data3） | 1行（item1、item2） |
| 横軸に並ぶもの | 1列目（item1、item2） | 1行目（data1、data2、data3） |
| `header` に書くもの | 列の見出し（`data1`） | 行の見出し（`item1`） |

右端に合計の列があると、行ごとに読んだときに、合計も横軸に並びます。`data="A3:D5"` のように、合計を除いた範囲を書きます。

## 許可する内容

- 1つ以上の [`<bar>`](/tags/bar)、[`<line>`](/tags/line)、[`<pie>`](/tags/pie)
- 3つまでの [`<axis>`](/tags/axis)（数字の目盛りが2つ、項目の軸が1つまで。省略可）
- 1つの [`<title>`](/tags/title)（省略可）
- 1つの [`<legend>`](/tags/legend)（省略可）

## メモ

- 表の1列目が横軸に並びます。`<bar>` などに書いていない列は、グラフに出ません。
- 1列目が `type="date"` だと、日付の間の長さのとおりに並びます。週ごとの日付では、間の日が空いて、棒が細くなります。同じ間隔で並べるときは、`type="text"` で書きます。
- 別のシートの表は、[`シートの名前!` を前に付けて](#data)書きます。
- 表の `name` を書くと、行数が変わる表でも、全部の行がグラフに入ります。合計の行は、[すぐ下（`A+1`）](/attributes/address#below)に別の表で書けば、入りません。
- セルの中に書くと、行の高さがグラフに合わせて広がります（409ポイントまで）。`rowspan` のセルでは広がりません。
- 横棒と縦棒は、1つのグラフに混ぜられません。`horizontal` と `stacked` は、全部の `<bar>` に付きます。
- `data` のシートや表がないとき、`<bar>`、`<line>`、`<pie>` が1つもないとき、`header` の見出しが表にないときは、グラフを置かずにログに残します。

### header {#header}

- `<bar>`、`<line>`、`<pie>` の `header` は、表の見出しと同じ文字にします。
- よく変わる見出しは、[const](/template/const) で名前を付け、`<th>` と `header` の両方で使うと、1か所を直すだけで済みます。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">
    <tr><th>item</th><th>data1</th><th>data2</th><th>data3</th></tr>
    <tr><td>item1</td><td>20</td><td>25</td><td>30</td></tr>
    <tr><td>item2</td><td>10</td><td>15</td><td>5</td></tr>
  </table>

  <!-- 横棒を積み上げ、項目を表と同じ順に並べる -->
  <chart address="F3" data="table1"
         horizontal="true" reversed="true" stacked="true">
    <bar header="data1"/>
    <bar header="data2"/>
    <bar header="data3"/>
  </chart>

  <!-- 行ごとに読む。大きさは cm -->
  <chart address="F20" data="table1" transposed="true"
         width="12" height="7">
    <bar header="item1"/>
    <bar header="item2"/>
  </chart>
</sheet>
```
