# 切り替える（if）

条件が成り立つときだけ、`{{/if}}` までを出します。

```xml
{{#if note}}<cell address="A7">備考: {{ note }}</cell>{{/if}}
```

`{{:else if}}` と `{{:else}}` で、分けられます。上から調べて、最初に合った所だけを出します。

```xml
{{#if item.price >= 1000}}<td>高い</td>
{{:else if item.price >= 500}}<td>ふつう</td>
{{:else}}<td>安い</td>
{{/if}}
```

条件には、[式](/template/expression)を書けます。

| 書き方 | 成り立つとき |
|---|---|
| `{{#if note}}` | 値がある |
| `{{#if items}}` | リストに1件以上ある |
| `{{#if qty >= 10}}` | 10以上 |
| `{{#if customer == "株式会社A"}}` | 等しい |
| `{{#if qty >= 10 and price >= 1000}}` | 両方が成り立つ |

`class` の値だけを変えるときは、[`? :`](/template/expression#class) が短く書けます。

## 「ない」とみなす値 {#falsy}

`{{#if 名前}}` が成り立たないのは、次の4つです。

- YAML にない
- 空（スペースだけのときも）
- 空のリスト
- `false`（`False`、`FALSE` も）

> [!NOTE] メモ
> `0`、`no`、`off`、`null` は「ある」とみなします。値を文字として読むためです。数は `{{#if discount > 0}}` のように比べます。
>
> `{{#if items.length}}` は、0件でも成り立ちます。件数の `0` も「ある」になるためです。リストは `{{#if items}}` と書きます。
