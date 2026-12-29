# \<th>

表の見出しのセルです。`<tr>` の中に書きます。

```xml
<table address="A3">
  <tr class="font-bold"><th>品名</th><th>金額</th></tr>
  <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
</table>
```

[`<td>`](/tags/td) と、できるセルは同じです。太字などは、`class` で付けます。

| 属性 | 決めること |
|---|---|
<!--@include: ../parts/cell-attributes.md-->

| 中に書くタグ | 書くもの |
|---|---|
<!--@include: ../parts/cell-children.md-->
