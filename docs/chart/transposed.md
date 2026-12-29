<script setup>
import ReadDirection from './ReadDirection.vue'
</script>

# 行と列を入れ替えて読む（transposed）

グラフは、ふつう表を列ごとに読みます。`transposed="true"` と書くと、行ごとに読みます。書かないときは、`false` と同じです。

<ReadDirection />

同じ色のセルが、同じ色の棒になります。下線の付いた見出しは、横軸に並びます。

| `transposed` | `false` | `true` |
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
