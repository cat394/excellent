# group

キーの値が同じ項目を、グループにまとめます。

```xml
{{const items = [
  {name: 'item1', type: 'a'},
  {name: 'item2', type: 'b'},
  {name: 'item3', type: 'a'}
]}}
{{const groups = group(items, 'type')}}

<!-- groups
[
  {
    key: 'a',
    items: [
      {name: 'item1', type: 'a'},
      {name: 'item3', type: 'a'}
    ]
  },
  {
    key: 'b',
    items: [
      {name: 'item2', type: 'b'}
    ]
  }
]
-->
```

## 引数 {#arguments}

`group(リスト, 'キー')`

| 引数 | 渡す値 | 例 |
|---|---|---|
| リスト | まとめるリスト | `items` |
| キー | 比べるキー。`'…'` で囲む。オブジェクトの中は `.` でつなぐ | `'type'`、`'type.name'` |

どちらも必須です。リストは、名前で渡します。YAML のリストも渡せます。`[ ]` で直接は書けません。

## 戻り値 {#returns}

グループのリストです。1つのグループには、次の2つが入っています。

| 名前 | 中身 |
|---|---|
| `key` | まとめた値 |
| `items` | その値の項目のリスト |

リストでないものを渡すと、`[]` が返り、ログに残ります。

## メモ {#rule}

- `{{#each groups as g}}` でくり返し、`{{ g.key }}` と `{{#each g.items as item}}` で使います。[`{{#each}}`](/template/each) を参照してください。
- グループも項目も、リストに出てきた順に並びます。
- グループの数は、`{{ groups.length }}` です。
- 2つのキーで分けるときは、グループの `items` をもう一度まとめます（`group(g.items, 'name')`）。
- 値は、文字として比べます。
- キーのない項目は、`key` が空のグループにまとまります。
- キーを `'…'` で囲まないときは、ブックを作らずに中止します。
