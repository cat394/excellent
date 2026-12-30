# rowspan

下のセルとつなげて、1つのセルにします。つなげる行の数を書きます。`<cell>`、`<th>`、`<td>` に書けます。

```xml
<sheet name="sheet1">
  <table address="A1">
    <!-- cell1 は A1 と A2、cell3 は B2 に入る -->
    <tr><td rowspan="2">cell1</td><td>cell2</td></tr>
    <tr><td>cell3</td></tr>
  </table>
</sheet>
```

## メモ

- 値は、1以上の[整数](/attributes/values#number)です。
- 次の行のセルは、つなげた分だけ右にずれます。
- 右のセルとつなげるときは、[`colspan`](/attributes/colspan) を参照してください。両方を一緒に書けます。
- つなげたセルの中に画像やグラフを書いても、行の高さは広がりません。
- 1以上の整数でないときは、つなげずにログに残します。
