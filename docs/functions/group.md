# 同じ値ごとにまとめる（group）

`group(リスト, 'キー')` は、キーの値が同じ項目をまとめた、グループのリストを返します。

```xml
{{#each group(tasks, 'owner') as g}}
<tr><td>{{ g.key }}（{{ g.items.length }}件）</td></tr>
{{#each g.items as task}}
<tr><td>{{ task.name }}</td></tr>
{{/each}}
{{/each}}
```

| 名前 | 中身 |
|---|---|
| `g.key` | まとめた値 |
| `g.items` | その値の項目のリスト |

- キーは、`'owner'` のように囲みます。まとまりの中のキーは、`'owner.name'` と書きます。
- グループも項目も、リストに出てきた順に並びます。
- 値は、文字として比べます。
- キーのない項目は、`g.key` が空のグループにまとまります。
- 2つのキーで分けるときは、中でもう一度使います（`{{#each group(g.items, 'phase') as p}}`）。
- グループの数は、`{{ group(tasks, 'owner').length }}` です。
