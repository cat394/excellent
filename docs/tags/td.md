# \<td>

表の値のセルです。`<tr>` の中に書きます。

```xml
<table address="A3">
  <tr class="font-bold"><th>品名</th><th>金額</th></tr>
  <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
</table>
```

見出しには、[`<th>`](/tags/th) を使います。

| 属性 | 決めること |
|---|---|
<!--@include: ../parts/cell-attributes.md-->

| 中に書くタグ | 書くもの |
|---|---|
<!--@include: ../parts/cell-children.md-->
