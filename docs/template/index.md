# テンプレートとYAML

変わる値を YAML に、形や色を XML に分けて書きます。値を入れて使う XML を、テンプレートと呼びます。

```yaml
# 見積書_A社.yaml
template: 見積書.xml
customer: 株式会社A
items:
  - name: 部品A
    price: 1200
  - name: 部品B
    price: 800
```

```xml
<!-- 見積書.xml -->
<book>
  <sheet name="見積書">
    <cell address="A1">{{ customer }} 御中</cell>
    <table address="A3">
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td>{{ item.price }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

「ブックを作る」では、YAML のほうを選びます。ブックの名前は、YAML の名前と同じになります。

## 値を入れる `{{ 名前 }}` {#value}

| 書き方 | 入るもの |
|---|---|
| `{{ customer }}` | YAML の `customer` の値 |
| `{{ customer.name }}` | まとまりの中の値。`.` はいくつでもつなげます |
| `{{ items.length }}` | リストの件数 |
| `{{ item.price * 2 }}` | [式](/template/expression)の結果 |

- 値がないときは空にして、ログに残します。
- 値の `&` や `<` は、YAML にそのまま書けます。

## くり返す `{{#each}}` {#each}

| 書き方 | くり返すもの |
|---|---|
| `{{#each items as item}}` | リストの項目 |
| `{{#each items as item, i}}` | 同じ。`i` に、0からの番号が入ります |
| `{{#each 3 as n}}` | 決まった回数。`n` は 1、2、3 |
| `{{#each 10 - items.length as n}}` | 式の数だけ。0以下なら何も出しません |

終わりには `{{/each}}` を書きます。入れ子にするときは、外側と別の名前を付けます。

リストを返す[関数](/functions/)も書けます。

## 切り替える `{{#if}}` {#if}

```xml
{{#if item.price >= 1000}}<td>高い</td>
{{:else if item.price >= 500}}<td>ふつう</td>
{{:else}}<td>安い</td>
{{/if}}
```

上から調べて、最初に合った所だけを出します。`{{:else if}}` と `{{:else}}` は、省略できます。

### 「ない」とみなす値 {#falsy}

`{{#if 名前}}` が成り立たないのは、次の4つです。

- YAML にない
- 空（スペースだけのときも）
- 空のリスト
- `false`（`False`、`FALSE` も）

`0`、`no`、`off`、`null` は「ある」とみなします。数は `{{#if discount > 0}}` のように比べます。`{{#if items.length}}` は、0件でも成り立ちます。リストは `{{#if items}}` と書きます。

## コメント {#comment}

テンプレートの `<!-- … -->` は、値を入れる前に取り除きます。中の `{{ }}` は動きません。
