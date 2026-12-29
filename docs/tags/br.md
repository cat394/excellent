# \<br>

セルの中で改行します。`<cell>`、`<th>`、`<td>` の中に書きます。

```xml
<sheet name="sheet1">
  <cell address="A1">cell1<br/>cell1</cell>
</sheet>
```

## 属性

ありません。

## メモ

- `<br>` だけだと、XML として読めないので、ブックを作れません。`<br/>` と書きます。
- 改行のあるセルは、`wrap` を書かなくても、折り返して表示します。

## 例

見出しの途中で改行します。

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr><th>header1<br/>unit1</th><th>header2<br/>unit2</th></tr>
    <tr><td>cell1</td><td>cell2</td></tr>
  </table>
</sheet>
```
