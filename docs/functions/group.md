# 同じ値ごとにまとめる（group）

キーの値が同じ項目を、グループにまとめます。

```xml
<!-- YAML の値
tasks:
  - name: 設計
    owner: 佐藤
  - name: 実装
    owner: 鈴木
  - name: 試験
    owner: 佐藤
-->

<!-- group(tasks, 'owner') の戻り値
[
  {
    key: '佐藤',
    items: [
      { name: '設計', owner: '佐藤' },
      { name: '試験', owner: '佐藤' }
    ]
  },
  {
    key: '鈴木',
    items: [
      { name: '実装', owner: '鈴木' }
    ]
  }
]
-->

{{#each group(tasks, 'owner') as g}}
<tr><td>{{ g.key }}（{{ g.items.length }}件）</td></tr>
{{#each g.items as task}}
<tr><td>{{ task.name }}</td></tr>
{{/each}}
{{/each}}
```

## 引数 {#arguments}

`group(リスト, 'キー')`

| 引数 | 渡す値 | 例 |
|---|---|---|
| リスト | まとめるリスト | `tasks` |
| キー | 比べるキー。`'…'` で囲みます。まとまりの中は `.` でつなぎます | `'owner'`、`'owner.name'` |

どちらも省略できません。

## 戻り値 {#returns}

グループのリストです。`as g` と名前を付けたとき、1つのグループには次の2つが入っています。

| 名前 | 中身 | 例 |
|---|---|---|
| `g.key` | まとめた値 | `'佐藤'` |
| `g.items` | その値の項目のリスト | `[{ name: '設計', … }, { name: '試験', … }]` |

リストでないものを渡すと、`[]` が返り、ログに残ります。

## 決まり {#rule}

- グループも項目も、リストに出てきた順に並びます。
- 値は、文字として比べます。
- キーのない項目は、`g.key` が空のグループにまとまります。
- 2つのキーで分けるときは、中でもう一度使います（`{{#each group(g.items, 'phase') as p}}`）。
- グループの数は、`{{ group(tasks, 'owner').length }}` です。
