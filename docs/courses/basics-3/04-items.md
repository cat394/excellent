---
outline: 2
---

# 4. 買う物を並べる

「買う物」のシートに、次の表を作ります。

| 買う物 | 値段 | 数 |
|---|---|---|
| 豆腐 | 90円 | 2 |
| 鮭（1切れ） | 220円 | 3 |
| 菜の花 | 180円 | 1 |
| 卵（10個） | 280円 | 1 |
| ねぎ | 120円 | 1 |

使うのは、基礎②で料理の表を作ったときと同じ、オブジェクトの配列と、くり返しです。

## 買う物を、配列にする {#step1}

1つの行を、1つのオブジェクトにします。買う物は `name`、値段は `price`、数は `amount` というキーにします。5つのオブジェクトを並べた配列に、`items` という名前を付けます。

`dishes` を見本にして、`steps` の下に、自分で書いてみてください。

::: details 答え
```xml
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}}
{{const items = [ // [!code ++]
  {name: '豆腐', price: 90, amount: 2}, // [!code ++]
  {name: '鮭（1切れ）', price: 220, amount: 3}, // [!code ++]
  {name: '菜の花', price: 180, amount: 1}, // [!code ++]
  {name: '卵（10個）', price: 280, amount: 1}, // [!code ++]
  {name: 'ねぎ', price: 120, amount: 1} // [!code ++]
]}} // [!code ++]
<sheet name="{{ title }}">
```
:::

## 配列を、表にする {#step2}

次は、表です。題名と日にちの下に、`A3` から始めます。

- 色と線の `class` は、献立の表と同じです。
- 取り出した1つの買う物には、`item` という名前を付けます。
- 行の高さは、`h-24` にします。
- 値段の `format` は、`#,##0"円"` です。3桁ごとに `,` を入れて、「円」を足す見せ方です。
- 数は、`text-center` で真ん中にそろえます。

これも、先に自分で書いてみてください。思い出せないときは、[基礎②の8章](/courses/basics-2/08-rows)を見てかまいません。

::: details 答え
```xml
  <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
  <table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code ++]
    <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code ++]
      <th>買う物</th><th>値段</th><th>数</th> // [!code ++]
    </tr> // [!code ++]
    {{#each items as item}} // [!code ++]
    <tr class="h-24"> // [!code ++]
      <td>{{ item.name }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code ++]
      <td class="text-center">{{ item.amount }}</td> // [!code ++]
    </tr> // [!code ++]
    {{/each}} // [!code ++]
  </table> // [!code ++]
</sheet>
```
:::

作ってみると、5つの買う物に、値段と数が並びます。

自分で書いたものと答えが少し違っていても、ブックが同じなら大丈夫です。次の章からは、下の「ここまでのコード」に書き足していきます。

次は、[1行ずつ金額を計算します](/courses/basics-3/05-formula)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3, shop: '駅前のスーパー'} }}
  {{const dishes = [
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
    {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10},
    {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15}
  ]}}
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}}
  {{const items = [
    {name: '豆腐', price: 90, amount: 2},
    {name: '鮭（1切れ）', price: 220, amount: 3},
    {name: '菜の花', price: 180, amount: 1},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1}
  ]}}
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
      <print paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>いただきます</center>
        </footer>
      </print>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      {{#each dishes as dish}}
      <tr>
        <td><img src="{{ dish.picture }}" height="2.5"/></td>
        <td>{{ dish.name }}</td>
        <td format='0"分"'>{{ dish.minutes }}</td>
      </tr>
      {{/each}}
      <tr class="h-24">
        <td></td>
        <td>合計</td>
        <td type="formula-r1c1" format='0"分"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
    <table address="A+2" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>作る順番</th>
      </tr>
      {{#each steps as step}}
      <tr class="h-24">
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  <sheet name="買う物">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">買う物</cell>
    <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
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
