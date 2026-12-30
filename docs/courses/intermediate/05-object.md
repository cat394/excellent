---
outline: 2
---

# 5. 日にちと店をまとめる

題名の下に、買い物に行く日にちと店を書きます。

excellent には、いくつもの値を1つの変数にまとめる方法が、リストのほかにもう1つあります。それが、**オブジェクト**です。

リストでは、まとめた値を番号で取り出しました。オブジェクトでは、それぞれの値に呼びやすい名前を付けておき、その名前で取り出します。この名前を、**キー**といいます。

ここでは、日にちに `day`、店に `shop` という名前を付けて、`trip` という1つの変数にまとめます。

## オブジェクトを作る {#step1}

オブジェクトは、波かっこ `{ }` で囲んで作ります。`title` の下に、次の1行を足します。

```xml
{{const title = '今週の買い物'}}
{{const trip = {day: '4月5日', shop: '駅前のスーパー'} }} // [!code ++]
{{const items = ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']}}
```

| 書いたもの | 意味 |
|---|---|
| `{` と `}` | オブジェクトの始まりと終わり |
| `day` と `shop` | キー。自分で決める |
| `:` | 左のキーと、右の値を結び付ける |
| `,` | 次のキーとの区切り |

最後の `} }}` は、`}` がオブジェクトの終わり、`}}` が二重の波かっこの終わりです。見分けやすいように、間を1つ空けています。

## キーで取り出す {#step2}

変数の名前の後ろに、`.` とキーを書きます。日にちは `{{ trip.day }}`、店は `{{ trip.shop }}` です。

```xml
<sheet name="{{ title }}">
  <head>
    <column address="A" width="24"/>
  </head>
  <cell address="A1" class="text-16 text-center align-middle h-45">{{ title }}</cell>
  <cell address="A2" class="text-center">{{ trip.day }} {{ trip.shop }}</cell> // [!code ++]
  <table address="A3" class="align-middle border border-[#CFCCC2]">
```

作ってみると、題名の下に「4月5日 駅前のスーパー」と出ます。

## リストとオブジェクトの使い所 {#difference}

リストから1つの値を取り出すときは、それが何番かを覚えておく必要がありました。オブジェクトは名前で取り出すので、`trip.day` と見ただけで、日にちだと分かります。

一方、`{{#each}}` で1つずつ順に取り出すときは、番号を覚えなくてよいので、リストが便利です。

| | 取り出し方 | 向いている所 |
|---|---|---|
| リスト | 番号で `items[0]` | 並べて、くり返す |
| オブジェクト | キーで `trip.day` | 1つずつ、名前で呼び出す |

2つは、一緒に使うこともよくあります。次の章では、リストの中にオブジェクトを並べて、[買う物に値段と数を付けます](/courses/intermediate/06-items)。

::: details ここまでのコード
```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}}
  {{const trip = {day: '4月5日', shop: '駅前のスーパー'} }}
  {{const items = ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']}}
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" class="text-center">{{ trip.day }} {{ trip.shop }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td>{{ item }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
