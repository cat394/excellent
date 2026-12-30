---
outline: 2
---

<script setup>
import RowsAndObjects from '../../figures/RowsAndObjects.vue'
</script>

# 6. 値段と数を付ける

この章では、次の表を作ります。

| 買う物 | 値段 | 数 |
|---|---|---|
| 豆腐 | 90円 | 3 |
| 鮭（1切れ） | 220円 | 5 |
| 菜の花 | 180円 | 2 |
| 卵（10個） | 280円 | 1 |
| ねぎ | 120円 | 1 |

配列とオブジェクトを一緒に使うと、この表を、見たままの形で値にできます。

## 1つの行を、オブジェクトにする {#step1}

1つの行には、名前、値段、数の3つの値があります。それぞれの列にキーを付けて、1つのオブジェクトにまとめます。

<RowsAndObjects subject="items" kind="object" />

`90` や `3` のような数は、`' '` で囲まずに、そのまま書きます。

## 行の並びを、配列にする {#step2}

ほかの行も、同じ形のオブジェクトにします。それを上から順に並べると、配列になります。左の数字は、配列の番号です。

<RowsAndObjects subject="items" kind="array" />

`items` を、この配列に書き換えます。

```xml
{{const trip = {day: '4月5日', shop: '駅前のスーパー'} }}
{{const items = ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']}} // [!code --]
{{const items = [ // [!code ++]
  {name: '豆腐', price: 90, amount: 3}, // [!code ++]
  {name: '鮭（1切れ）', price: 220, amount: 5}, // [!code ++]
  {name: '菜の花', price: 180, amount: 2}, // [!code ++]
  {name: '卵（10個）', price: 280, amount: 1}, // [!code ++]
  {name: 'ねぎ', price: 120, amount: 1} // [!code ++]
]}} // [!code ++]
```

長くなるので、1つの買う物を1行に書きました。`,` の後ろで、改行してかまいません。

取り出し方も、前の章までの2つをつなげるだけです。番号で行を選び、キーで列を選びます。

| 書いたもの | 取り出せる値 |
|---|---|
| `items[0]` | `{name: '豆腐', price: 90, amount: 3}` |
| `items[0].name` | `'豆腐'` |
| `items[1].price` | `220` |

## 値段と数を表に入れる {#step3}

```xml
<sheet name="{{ title }}">
  <head>
    <column address="A" width="24"/>
    <column address="B:E" width="12"/> // [!code ++]
  </head>
  <cell address="A1" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code --]
  <cell address="A2" class="text-center">{{ trip.day }} {{ trip.shop }}</cell> // [!code --]
  <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code ++]
  <cell address="A2" colspan="3" class="text-center">{{ trip.day }} {{ trip.shop }}</cell> // [!code ++]
  <table address="A3" class="align-middle border border-[#CFCCC2]">
    <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
      <th>買う物</th> // [!code --]
      <th>買う物</th><th>値段</th><th>数</th> // [!code ++]
    </tr>
    {{#each items as item}}
    <tr class="h-24">
      <td>{{ item }}</td> // [!code --]
      <td>{{ item.name }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code ++]
      <td class="text-center">{{ item.amount }}</td> // [!code ++]
    </tr>
    {{/each}}
  </table>
</sheet>
```

くり返しの1回目では、`item` に `items[0]`、つまり豆腐のオブジェクトが入ります。だから、`{{ item.name }}` で名前を、`{{ item.price }}` で値段を取り出せます。

`#,##0"円"` は、3桁ごとに `,` を入れて「円」を足す見せ方です。

`address="B:E"` は、「B 列から E 列まで」です。4つの列の幅を、まとめて決めています。D 列と E 列は、後の章で使います。列が増えたので、題名と予定の `colspan` も3にしました。

作ってみると、5つの買う物に、値段と数が並びます。

次は、[1行ずつ金額を計算します](/courses/intermediate/07-formula)。

::: details ここまでのコード
```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}}
  {{const trip = {day: '4月5日', shop: '駅前のスーパー'} }}
  {{const items = [
    {name: '豆腐', price: 90, amount: 3},
    {name: '鮭（1切れ）', price: 220, amount: 5},
    {name: '菜の花', price: 180, amount: 2},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1}
  ]}}
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" colspan="3" class="text-center">{{ trip.day }} {{ trip.shop }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td class="text-center">{{ item.amount }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
