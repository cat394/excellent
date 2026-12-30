---
outline: 2
---

# 5. 日にちと店をまとめる

題名の下に、買い物に行く日にちと店を書きます。どちらも、今週の買い物の「予定」です。前の章のリストで書くと、次のようになります。

```xml
{{const trip = ['4月5日', '駅前のスーパー']}}
```

日にちは `trip[0]`、店は `trip[1]` で取り出せます。でも、番号を見ただけでは、何の値なのかが分かりません。

## 名前を付けてまとめる {#name}

買う物は、どれも同じ種類の値なので、番号で足りました。日にちと店は、種類の違う値です。そこで、番号の代わりに、`day` と `shop` という名前を付けて、1つにまとめます。

このように、名前を付けた値をまとめたものを、**オブジェクト**といいます。それぞれの値に付けた名前は、**キー**といいます。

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

リストの値は番号で、オブジェクトの値はキーで取り出します。`{{ trip.day }}` のように、オブジェクトの名前の後ろに、`.` とキーを書きます。これなら、日にちだと分かります。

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

## リストとオブジェクトの違い {#difference}

| | 書き方 | 取り出し方 |
|---|---|---|
| リスト | `['豆腐', '菜の花']` | 番号で `items[0]` |
| オブジェクト | `{day: '4月5日', shop: '駅前のスーパー'}` | キーで `trip.day` |

同じ種類の値を、いくつも並べるときは、リストを使います。1つのものについて、種類の違う値をまとめるときは、オブジェクトを使います。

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
