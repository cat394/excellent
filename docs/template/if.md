# #if

#ifブロックは、条件が成り立つときだけ、`{{#if 条件}}` から `{{/if}}` までを出します。

```xml
<sheet name="sheet1">
  {{#if name1}}
  <cell address="A1">{{ name1 }}</cell>
  {{/if}}
</sheet>
```

`{{:else if}}` と `{{:else}}` で、分けられます。上から調べて、最初に合った所だけを出します。

```xml
<sheet name="sheet1">
  {{#if value1 >= 100}}
  <cell address="A1">cell1</cell>
  {{:else if value1 >= 50}}
  <cell address="A1">cell2</cell>
  {{:else}}
  <cell address="A1">cell3</cell>
  {{/if}}
</sheet>
```

条件には、[式](/template/expression)を書けます。

| 書き方 | 成り立つとき |
|---|---|
| `{{#if name1}}` | 値がある |
| `{{#if items}}` | 配列に1件以上ある |
| `{{#if value1 >= 10}}` | 10以上 |
| `{{#if name1 == 'item1'}}` | 等しい |
| `{{#if value1 >= 10 and value2 >= 100}}` | 両方が成り立つ |

## `false` として扱う値 {#falsy}

`{{#if 名前}}` は、次の4つを `false` として扱います。ほかの値は、`true` として扱います。

- YAML にない
- 空（スペースだけのときも）
- 空の配列
- `false`（`False`、`FALSE` も）

`0` は `true` として扱います。Excel の `A1<>""` と同じです。`no`、`off`、`null` も、ふつうの文字なので `true` です。数は `{{#if value1 > 0}}` のように比べます。

## メモ

- `class` の値だけを変えるときは、[三項演算子](/template/ternary#use)が短く書けます。
- 配列があるかは、`{{#if items}}` と書きます。`{{#if items.length}}` は、0件でも成り立ちます。件数の `0` も `true` として扱うためです。
- 名前が YAML にないときも、ログには残りません。
- `{{/if}}` がないとき、`{{:else}}` の後ろに `{{:else if}}` があるときは、ブックを作らずに中止します。
