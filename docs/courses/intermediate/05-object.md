---
outline: 2
---

# 5. 日にちと店をまとめる

買い物に行く日にちと店を、題名の下に書きます。

## 1つにまとめる {#step1}

日にちと店は、どちらも「今週の買い物に行く予定」の値です。ばらばらに名前を付ける代わりに、1つにまとめます。

```xml
{{const title = '今週の買い物'}}
{{const trip = {day: '4月5日', shop: '駅前のスーパー'} }} // [!code ++]
{{const items = ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']}}
```

`{ }` の中に、`名前: 値` を `,` で区切って書いたものを、**まとまり**といいます。プログラミングでは、**オブジェクト**とも呼びます。

`trip` というまとまりの中に、値が2つ入っています。`day` と `shop` は、それぞれの値に付けた名前で、**キー**といいます。

終わりの `}` はまとまりの、`}}` は `{{const` の終わりです。見分けやすいように、間を1つ空けています。

## キーで取り出す {#step2}

リストの値は、番号で取り出しました。まとまりの値は、キーで取り出します。`{{ trip.day }}` のように、`.` の後ろにキーを書きます。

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

## リストとまとまりの違い {#difference}

| | 書き方 | 取り出し方 |
|---|---|---|
| リスト | `['豆腐', '菜の花']` | 番号で `items[0]` |
| まとまり | `{day: '4月5日', shop: '駅前のスーパー'}` | キーで `trip.day` |

リストは、同じ種類のものを並べるのに向いています。まとまりは、1つのものについての、いろいろな値を持つのに向いています。

買う物は、いくつあるか分からないので、リストです。予定は、日にちと店の2つと決まっているので、まとまりです。

次は、この2つを組み合わせて、[買う物に値段と数を付けます](/courses/intermediate/06-items)。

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
