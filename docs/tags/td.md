# \<td>

表の値のセルを表します。`<tr>` の中に書きます。

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr><th>header1</th><th>header2</th></tr>
    <tr><td>cell1</td><td>cell2</td></tr>
  </table>
</sheet>
```

## 属性

| 属性 | 値 | 必須 | 内容 |
|---|---|---|---|
<!--@include: ../parts/cell-attributes.md-->

## 中に書くタグ

| タグ | 内容 |
|---|---|
<!--@include: ../parts/cell-children.md-->

## メモ

- [`<th>`](/tags/th) と、できるセルは同じです。見出しと値を、読み分けやすくするための区別です。
<!--@include: ../parts/cell-memo.md-->
<!--@include: ../parts/table-cell-memo.md-->

## 例

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr><th>header1</th><th>header2</th><th>header3</th></tr>
    <!-- 1,200 と表示する -->
    <tr><td>cell1</td><td type="number" format="#,##0">1200</td><td type="date">2027-01-31</td></tr>
    <!-- 2つの列を結合する -->
    <tr><td colspan="2">cell2</td><td type="formula">=B2*2</td></tr>
  </table>
</sheet>
```
