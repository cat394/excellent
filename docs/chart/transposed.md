# 月が横に並ぶ表（transposed）

`transposed="true"` と書くと、表の1列ではなく、1行が1本の線や棒になります。

```xml
<table address="A3" name="stores">
  <tr><th>店</th><th>4月</th><th>5月</th></tr>
  <tr><td>東京店</td><td>820</td><td>860</td></tr>
  <tr><td>大阪店</td><td>510</td><td>530</td></tr>
</table>

<chart address="E3" transposed="true" data="stores">
  <line header="東京店"/>
  <line header="大阪店"/>
</chart>
```

- `header` には、行の見出しを書きます。
- 右端に合計の列があるときは、`data="A3:C5"` のように、合計を除いた範囲を書きます。
