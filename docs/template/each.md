# #each

#eachブロックは、`{{#each 配列 as 名前}}` から `{{/each}}` までを、配列の項目の数だけくり返して出します。

```xml
<sheet name="sheet1">
  <table address="A1">
    {{#each items as item}}
    <tr><td>{{ item.name }}</td><td>{{ item.value }}</td></tr>
    {{/each}}
  </table>
</sheet>
```

| 書き方 | くり返すもの |
|---|---|
| `{{#each items as item}}` | 配列の項目 |
| `{{#each items as item, i}}` | 同じ。`i` に、0からの番号が入る |
| `{{#each ['item1', 'item2'] as name}}` | [直接書いた配列](/template/const#literal)の項目 |
| `{{#each 3 as n}}` | 決まった回数。`n` は 1、2、3 |
| `{{#each 10 - items.length as n}}` | [式](/template/expression)の数だけ。0以下なら何も出さない |
| `{{#each dates(start, end) as day}}` | [関数](/template/expression#function)が返す配列 |

## メモ

- `as` の後ろの名前は、自由に付けます。[スコープ](/scope)は、`{{/each}}` までです。
- 1から始まる番号は、`{{ i + 1 }}` と書きます。
- 値だけの配列（`- item1`）では、`{{ item }}` がその値です。
- 空の配列では、何も出しません。別のものを出すときは、`{{#if items}}` と `{{:else}}` で分けます。#eachブロックの中に `{{:else}}` は書けません。
- 入れ子にするときは、外側と別の名前を付けます。同じ名前だと、ブックを作らずに中止します。
- 名前が YAML にないとき、配列でも整数でもないとき、回数が Excel の行の数（1,048,576）を超えるときは、何も出さずにログに残します。
