# 同じ値ごとにまとめる（group）

キーの値が同じ項目を、グループにまとめます。

```xml
{{const tasks = [
  { name: '設計', owner: '佐藤' },
  { name: '実装', owner: '鈴木' },
  { name: '試験', owner: '佐藤' }
]}}
{{const groups = group(tasks, 'owner')}}

<!-- groups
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
```

`tasks` には、YAML のリストも渡せます。

## 引数 {#arguments}

`group(リスト, 'キー')`

| 引数 | 渡す値 | 例 |
|---|---|---|
| リスト | まとめるリスト | `tasks` |
| キー | 比べるキー。`'…'` で囲みます。まとまりの中は `.` でつなぎます | `'owner'`、`'owner.name'` |

どちらも省略できません。リストは、`[ ]` で直接書けないので、名前で渡します。

## 戻り値 {#returns}

グループのリストです。1つのグループには、次の2つが入っています。[`{{#each groups as g}}`](/template/each) でくり返して使います。

| 名前 | 中身 | 例 |
|---|---|---|
| `g.key` | まとめた値 | `'佐藤'` |
| `g.items` | その値の項目のリスト | `[{ name: '設計', … }, { name: '試験', … }]` |

リストでないものを渡すと、`[]` が返り、ログに残ります。

## 何度も使うとき {#reuse}

> [!WARNING] 注意
> `group` は、書いた所を通るたびに、リストを全部まとめ直します。大きいリストを `{{#each}}` の中で使うと、遅くなります。`{{#each}}` の前に `{{const}}` で名前を付けておくと、1回で済みます。

```xml
<!-- 1回だけまとめる -->
{{const groups = group(tasks, 'owner')}}
{{#each tasks as task}}
<tr><td>{{ task.name }}</td><td>{{ groups.length }}</td></tr>
{{/each}}

<!-- 作業の数だけ、まとめ直す -->
{{#each tasks as task}}
<tr><td>{{ task.name }}</td><td>{{ group(tasks, 'owner').length }}</td></tr>
{{/each}}
```

`dates` は、同じ期間なら前に作ったリストを使うので、どこに書いてもかまいません。

## 決まり {#rule}

- グループも項目も、リストに出てきた順に並びます。
- 値は、文字として比べます。
- キーのない項目は、`g.key` が空のグループにまとまります。
- 2つのキーで分けるときは、グループの `items` をもう一度まとめます（`group(g.items, 'phase')`）。
- グループの数は、`{{ groups.length }}` です。
