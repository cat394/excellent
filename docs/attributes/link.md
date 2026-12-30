# link

セル全体に、リンクを付けます。`<cell>`、`<th>`、`<td>` に書けます。

```xml
<sheet name="sheet1">
  <cell address="A1" link="https://example.com">cell1</cell>
</sheet>
```

| 行き先 | 例 |
|---|---|
| Web のページ | `https://example.com` |
| メール | `mailto:info@example.com` |
| ブックの中 | `#'sheet1'!A1` |

## メモ

- 見た目は、Excel のリンクの書式になります。[`class`](/attributes/class) で変えられます。
- 空の `link=""` なら、リンクは付きません。
