---
outline: 2
---

# 5. 日にちと店をまとめる

題名の下に、買い物に行く日にちと店を書きます。

## リストの良い所 {#review}

前の章のリストには、良い所が2つありました。

- 関連する値を、1つの名前でまとめられる。
- 並べた順番のとおりに、くり返せる。

買う物は、上から順に表に並べるので、リストがぴったりでした。

日にちと店も、どちらも「買い物の予定」なので、1つにまとめておくと便利です。ただ、この2つには、順番がありません。`trip[0]` のように番号で取り出すと、0番が日にちなのか店なのかを、覚えておくことになります。

## 名前を付けてまとめる {#name}

順番が関係ない値は、番号の代わりに、名前を付けてまとめます。日にちに `day`、店に `shop` という名前を付けておけば、その名前で値を呼び出せます。

このようにまとめたものを、**オブジェクト**といいます。それぞれの値に付けた名前は、**キー**といいます。

| | まとめ方 | 向いているもの |
|---|---|---|
| リスト | 関連する値を、**番号**でまとめる | 順番のある値。表に並べる買う物など |
| オブジェクト | 関連する値を、**名前**でまとめる | 順番が関係ない値。日にちと店など |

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

`day` と `shop` は、どちらを先に書いてもかまいません。

最後の `} }}` は、`}` がオブジェクトの終わり、`}}` が二重の波かっこの終わりです。見分けやすいように、間を1つ空けています。

## キーで取り出す {#step2}

リストの値は番号で、オブジェクトの値はキーで取り出します。`{{ trip.day }}` のように、オブジェクトの名前の後ろに、`.` とキーを書きます。何を取り出しているのかが、見ただけで分かります。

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

## 書き方を比べる {#difference}

| | 書き方 | 取り出し方 |
|---|---|---|
| リスト | `['豆腐', '菜の花']` | 番号で `items[0]` |
| オブジェクト | `{day: '4月5日', shop: '駅前のスーパー'}` | キーで `trip.day` |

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
