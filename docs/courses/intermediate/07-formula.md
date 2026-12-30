---
outline: 2
---

# 7. 1行ずつ金額を計算する

値段と数をかけて、買う物ごとの金額を出します。

## どの行でも同じ式を書く {#step1}

豆腐は4行目にあるので、金額は `=B4*C4` です。鮭は5行目なので `=B5*C5` です。行ごとに、番地が変わります。

でも、`<tr>` は1回しか書いていません。どの行でも使える、同じ式が要ります。

そこで、「自分のセルから見て、どこにあるか」で書きます。

```text
=RC[-2]*RC[-1]
```

- `RC[-2]` は、「同じ行の、2つ左」です。金額の列から見ると、値段があります。
- `RC[-1]` は、「同じ行の、1つ左」です。数があります。

これなら、豆腐の行でも、鮭の行でも、同じ式で計算できます。この書き方をするときは、`type` を `formula-r1c1` にします。

## 金額の列を足す {#step2}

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
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code --]
    <cell address="A2" colspan="3" class="text-center">{{ trip.day }} {{ trip.shop }}</cell> // [!code --]
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code ++]
    <cell address="A2" colspan="4" class="text-center">{{ trip.day }} {{ trip.shop }}</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th> // [!code --]
        <th>買う物</th><th>値段</th><th>数</th><th>金額</th> // [!code ++]
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td> // [!code ++]
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

列がまた1つ増えたので、`colspan` を4に変えました。

作ってみると、豆腐は270円、鮭は1,100円と出ます。できたブックで数を書き換えると、金額も変わります。

次は、[合計を出します](/courses/intermediate/08-total)。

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
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" colspan="4" class="text-center">{{ trip.day }} {{ trip.shop }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th><th>金額</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
