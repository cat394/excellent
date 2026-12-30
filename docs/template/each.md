# #each

`{{#each}}` から `{{/each}}` までを、くり返して出します。

```xml
<table address="A1">
  {{#each items as item}}
  <tr><td>{{ item.name }}</td><td>{{ item.price }}</td></tr>
  {{/each}}
</table>
```

| 書き方 | くり返すもの |
|---|---|
| `{{#each items as item}}` | リストの項目 |
| `{{#each items as item, i}}` | 同じ。`i` に、0からの番号が入ります |
| `{{#each 3 as n}}` | 決まった回数。`n` は 1、2、3 |
| `{{#each 10 - items.length as n}}` | [式](/template/expression)の数だけ。0以下なら何も出しません |
| `{{#each dates(start, end) as day}}` | [関数](/template/expression#function)が返すリスト |

- `as` の後ろの名前は、自由に付けます。[スコープ](/scope)は、`{{/each}}` までです。
- 1から始まる番号は、`{{ i + 1 }}` と書きます。
- 値だけのリスト（`- 赤`）では、`{{ item }}` がその値です。
- 入れ子にするときは、外側と別の名前を付けます。
