# \<th>

表の見出しのセルを表します。`<tr>` の中に書きます。

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr><th>header1</th><th>header2</th></tr>
    <tr><td>cell1</td><td>cell2</td></tr>
  </table>
</sheet>
```

## 属性

どれも省略できます。

| 属性 | 値 | 例 | 内容 |
|---|---|---|---|
<!--@include: ../parts/cell-attributes.md-->

## 許可する内容

<!--@include: ../parts/cell-children.md-->

## メモ

- [`<td>`](/tags/td) と、できるセルは同じです。HTML のように太字や中央揃えにはなりません。見た目は `class` で付けます。
<!--@include: ../parts/cell-memo.md-->
<!--@include: ../parts/table-cell-memo.md-->

## 例

```xml
<sheet name="sheet1">
  <table address="A1" class="border text-center">
    <!-- 見出しを2行にする -->
    <tr>
      <th rowspan="2">header1</th>
      <th colspan="2">header2</th>
    </tr>
    <tr><th>header3</th><th>header4</th></tr>
    <tr><td>cell1</td><td>cell2</td><td>cell3</td></tr>
  </table>
</sheet>
```
