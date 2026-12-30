# \<pie>

円グラフです。列の数字を、扇の大きさで見せます。`<chart>` の中に、1つだけ書きます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="D3" data="table1">
    <pie header="data1"/>
  </chart>
</sheet>
```

## 属性

| 属性 | 値 | 例 | 内容 |
|---|---|---|---|
| [`header`](/tags/chart#header) | [文字](/attributes/values#text) | `header2` | 使う列の見出し |

`header` は必須です。

## 許可する内容

- 1つの [`<label>`](/tags/label)（省略可）

## メモ

- 表の1列目が、扇の名前になり、凡例に出ます。
- 扇の色は、Excel の初めの色です。1つずつは変えられません。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">
    <tr><th>item</th><th>data1</th></tr>
    <tr><td>item1</td><td>50</td></tr>
    <tr><td>item2</td><td>30</td></tr>
    <tr><td>item3</td><td>20</td></tr>
  </table>
  <chart address="D3" data="table1">
    <title>title1</title>
    <pie header="data1">
      <!-- 割合を出す -->
      <label type="percent"/>
    </pie>
  </chart>
</sheet>
```
