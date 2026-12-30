# colspan

右のセルとつなげて、1つのセルにします。つなげる列の数を書きます。`<cell>`、`<th>`、`<td>` に書けます。

```xml
<sheet name="sheet1">
  <table address="A1">
    <!-- cell1 は A1 と B1、cell2 は C1 に入る -->
    <tr><td colspan="2">cell1</td><td>cell2</td></tr>
    <tr><td>cell3</td><td>cell4</td><td>cell5</td></tr>
  </table>
</sheet>
```

## メモ

- 値は、1以上の[整数](/attributes/values#number)です。
- 後ろに書いたセルは、つなげた分だけ右にずれます。
- 下のセルとつなげるときは、[`rowspan`](/attributes/rowspan) を参照してください。両方を一緒に書けます。
- 1以上の整数でないときは、つなげずにログに残します。
