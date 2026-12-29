# rowspan

下のセルとつなげて、1つのセルにします。`<cell>`、`<th>`、`<td>` に書けます。

```xml
<table address="A1">
  <tr><td rowspan="2">佐藤</td><td>設計</td></tr>
  <tr><td>試験</td></tr>
</table>
```

つなげる行の数を書きます。`佐藤` は A1 と A2 をつなげたセルに入り、次の行の `試験` は、ずれて B2 に入ります。

右のセルとつなげるときは、[`colspan`](/attributes/colspan) を書きます。
