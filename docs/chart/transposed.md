# 行と列を入れ替えて読む（transposed）

グラフは、ふつう表を列ごとに読みます。`transposed="true"` と書くと、行ごとに読みます。

```xml
<table address="A3" name="stores">
  <tr><th>店</th><th>4月</th><th>5月</th><th>6月</th></tr>
  <tr><td>東京店</td><td>820</td><td>860</td><td>910</td></tr>
  <tr><td>大阪店</td><td>510</td><td>530</td><td>560</td></tr>
</table>
```

同じ表でも、読み方で、できるグラフが変わります。

| | 書かない | `transposed="true"` |
|---|---|---|
| 1組の棒、1本の線になるもの | 1列（4月、5月、6月） | 1行（東京店、大阪店） |
| 横軸に並ぶもの | 1列目（東京店、大阪店） | 1行目（4月、5月、6月） |
| `header` に書くもの | 列の見出し（`4月`） | 行の見出し（`東京店`） |
| 分かること | 月ごとに、どの店が多いか | 店ごとに、売上がどう変わったか |

## 列ごとに読む

```xml
<chart address="F3" data="stores">
  <bar header="4月"/>
  <bar header="5月"/>
  <bar header="6月"/>
</chart>
```

横軸に店が並び、店ごとに、4月、5月、6月の3本の棒が立ちます。

## 行ごとに読む

```xml
<chart address="F3" data="stores" transposed="true">
  <line header="東京店"/>
  <line header="大阪店"/>
</chart>
```

横軸に月が並び、東京店と大阪店の、2本の線になります。

右端に合計の列があると、「合計」も横軸に並びます。`data="A3:D5"` のように、合計を除いた範囲を書きます。
