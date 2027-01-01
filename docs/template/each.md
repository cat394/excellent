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
| `{{#each items as item, i}}` | 同じ。`i` に、0からの[番号](#number)が入る |
| `{{#each ['item1', 'item2'] as name}}` | [直接書いた配列](/template/const#literal)の項目 |
| `{{#each 3 as n}}` | [決まった回数](#count)。`n` は 1、2、3 |
| `{{#each 10 - items.length as n}}` | [式](/template/expression)の数だけ。[行数をそろえる](#fill)ときに使う。0以下なら何も出さない |
| `{{#each dates(start, end) as day}}` | [関数](/template/expression#function)が返す配列 |

## 番号を付ける {#number}

`as item, i` と書くと、`i` に0からの番号が入ります。

```xml
<!-- 1 item1、2 item2、3 item3 -->
{{#each items as item, i}}
<tr><td>{{ i + 1 }}</td><td>{{ item }}</td></tr>
{{/each}}
```

- 1から始めるときは、`i + 1` と書きます。
- あとから Excel で行を削除しても、残りの番号は変わりません。変えたいときは、`<td type="formula">=ROW()-1</td>` のような [Excel の式](/attributes/type#formula)を検討してください。

## 決まった回数くり返す {#count}

配列の代わりに回数を書くと、その数だけくり返します。

```xml
<table address="A1">
  <tr><th>番号</th><th>名前</th></tr>
  <!-- 番号が1から5までの、5行 -->
  {{#each 5 as n}}
  <tr><td>{{ n }}</td><td></td></tr>
  {{/each}}
</table>
```

- 名前をあとから書き込めるように、空の行をまとめて用意するときなどに使えます。

## 空の行を足して、行数をそろえる {#fill}

足りない数だけくり返すと、配列の件数が変わっても、表がいつも同じ行数になります。

```xml
{{#each items as item}}
<tr><td>{{ item }}</td></tr>
{{/each}}
<!-- items が2件なら、空の行が3行。合わせて5行 -->
{{#each 5 - items.length as n}}
<tr><td/></tr>
{{/each}}
```

- 配列の件数が5より多いと、表はその分だけ長くなります。

## メモ

- `as` の後ろの名前は、自由に付けます。[スコープ](/scope)は、`{{/each}}` までです。
- 値だけの配列（`- item1`）では、`{{ item }}` がその値です。
- 空の配列では、何も出しません。別のものを出すときは、`{{#if items}}` と `{{:else}}` で分けます。#eachブロックの中に `{{:else}}` は書けません。
- 入れ子にするときは、外側と別の名前を付けます。同じ名前だと、ブックを作らずに中止します。
- 名前が YAML にないとき、配列でも整数でもないとき、回数が Excel の行の数（1,048,576）を超えるときは、何も出さずにログに残します。
