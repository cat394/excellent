# \<br>

セルの中で改行します。`<cell>`、`<th>`、`<td>` と、その中の `<span>` に書きます。

```xml
<sheet name="sheet1">
  <cell address="A1">line1<br/>line2</cell>
</sheet>
```

## 属性

ありません。

## メモ

- `<br>` だけだと、XML として読めないので、ブックを作れません。`<br/>` と書きます。
- 改行のあるセルは、`wrap` を書かなくても、折り返して表示します。

## 例

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr><th>header1<br/>unit1</th><th>header2<br/>unit2</th></tr>
    <tr><td>cell1</td><td>cell2</td></tr>
  </table>
</sheet>
```
