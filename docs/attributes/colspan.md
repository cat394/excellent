# colspan

右のセルとつなげて、1つのセルにします。`<cell>`、`<th>`、`<td>` に書けます。

```xml
<table address="A1">
  <tr><td colspan="2">合計</td><td>1200</td></tr>
  <tr><td>部品A</td><td>2個</td><td>1200</td></tr>
</table>
```

つなげる列の数を書きます。`合計` は A1 と B1 をつなげたセルに入り、後ろの `1200` は、ずれて C1 に入ります。

下のセルとつなげるときは、[`rowspan`](/attributes/rowspan) を書きます。
