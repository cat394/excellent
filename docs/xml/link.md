# リンク（link）

セル全体に、リンクを付けます。`<cell>`、`<th>`、`<td>` に書けます。

```xml
<td link="https://example.com">会社のページ</td>
```

| 行き先 | 書き方 |
|---|---|
| Web のページ | `link="https://example.com"` |
| メール | `link="mailto:info@example.com"` |
| ブックの中 | `link="#'シート名'!A1"` |

空の `link=""` なら、リンクは付きません。
