---
next: false
---

# くり返しの機能

`{{#each}}` でできることを、1ページに1つずつ、サンプルコードで紹介します。どのページからでも読めます。

| 機能 | 使うもの |
|---|---|
| [決まった回数くり返す](/courses/loop/count) | `{{#each 3 as n}}` |
| [空の行を足して、行数をそろえる](/courses/loop/fill) | `{{#each 10 - items.length as n}}` |
| [番号を付ける](/courses/loop/number) | `{{#each items as item, i}}` |
| [1行おきに色を付ける](/courses/loop/stripe) | `{{ i % 2 == 1 ? … : … }}` |
| [列をくり返す](/courses/loop/column) | `<tr>` の中の `{{#each}}` |
| [くり返しの中でくり返す](/courses/loop/nest) | `{{#each}}` の中の `{{#each}}` |
| [同じ種類ごとにまとめる](/courses/loop/group) | `group(items, 'type')` |
| [日付を並べる](/courses/loop/dates) | `dates(start, end)` |
| [配列が空のときに、別の行を書く](/courses/loop/empty) | `{{#if items}}` と `{{:else}}` |

ブックを作りながら順に覚えるときは、[基礎②](/courses/basics-2/01-open)を参照してください。
