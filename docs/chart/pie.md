# 円グラフ（pie）

列の数字を、扇の大きさで見せます。

```xml
<table address="A3" name="costs">
  <tr><th>費目</th><th>金額</th></tr>
  <tr><td>人件費</td><td>540</td></tr>
  <tr><td>広告費</td><td>180</td></tr>
</table>

<chart address="D3" data="costs">
  <title>経費の内訳</title>
  <pie header="金額">
    <label type="percent"/>
  </pie>
</chart>
```

表の1列目が、扇の名前になります。`header` は、使う列の見出しです。

- `<pie>` は、1つのグラフに1つだけ書きます。
- 割合や金額は、[`<label>`](/chart/label) で出します。
- 扇の色は、Excel の初めの色です。
