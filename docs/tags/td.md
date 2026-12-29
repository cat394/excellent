# \<th>、\<td>

表のセルです。`<tr>` の中に書きます。

```xml
<table address="A3">
  <tr><th>品名</th><th>金額</th></tr>
  <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
</table>
```

`<th>` は見出し、`<td>` は値に使います。見た目は同じなので、太字などは `class` で付けます。

| 属性 | 決めること |
|---|---|
<!--@include: ../parts/cell-attributes.md-->

| 中に書くタグ | 書くもの |
|---|---|
| [`<br/>`](/tags/br) | 改行 |
| [`<span>`](/tags/span) | 一部だけ見た目を変える文字 |
| [`<img>`](/tags/img) | 画像 |
| [`<chart>`](/tags/chart) | グラフ |
