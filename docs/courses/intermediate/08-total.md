---
outline: 2
---

# 8. 合計を出す

表のいちばん下に、合計の行を足します。

## 行が増えても直さなくてよい式 {#step1}

買う物は4行目から始まります。終わりの行は、買う物の数で変わります。でも、いつも合計の1つ上です。それを、そのまま式にします。

```text
=SUM(R4C:R[-1]C)
```

- `R4C` は、「4行目の、同じ列」です。
- `R[-1]C` は、「1つ上の行の、同じ列」です。

`[ ]` の付かない数は、行や列の番号そのものです。`[ ]` の付いた数は、自分から見た場所です。

## 合計の行を足す {#step2}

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
      <tr class="h-28 font-bold"> // [!code ++]
        <td></td> // [!code ++]
        <td></td> // [!code ++]
        <td class="text-center">合計</td> // [!code ++]
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code ++]
      </tr> // [!code ++]
    </table>
  </sheet>
</book>
```

合計の行は、`{{/each}}` の**下**に書きます。上に書くと、買う物の数だけ合計がくり返されてしまいます。

作ってみると、合計は2,130円です。

## 遊んでみる {#play}

`items` から、ねぎの1行を消してみてください。合計の行が1つ上がって、2,010円になります。式は直していません。

試し終わったら、元に戻しておきます。次は、[旬の物に印を付けます](/courses/intermediate/09-if)。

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
      <tr class="h-28 font-bold">
        <td></td>
        <td></td>
        <td class="text-center">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
