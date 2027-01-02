---
outline: 2
---

# 4. 買う物を並べる

前の章で作った「買う物」のシートには、まだ題名と、日にちと店の名前しかありません。その下に、買う物の表を足します。次の表が、この章で足す表の完成イメージです。

```sheet 3
| 買う物 | 値段 | 数 |
| 豆腐 | 90円 | 2 |
| 鮭（1切れ） | 220円 | 3 |
| 菜の花 | 180円 | 1 |
| 卵（10個） | 280円 | 1 |
| ねぎ | 120円 | 1 |
```

使うのは、基礎②で料理の表を作ったときと同じ、オブジェクトの配列と、くり返しです。

## 買う物の名前、値段、数を、配列に書く {#step1}

1つの行を、1つのオブジェクトにします。買う物は `name`、値段は `price`、数は `amount` というキーにします。5つのオブジェクトを並べた配列に、`items` という名前を付けます。

`dishes` と同じ形で、`steps` の下に書きます。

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

## 買う物の表を作る {#step2}

次は、表です。行の書き方は、[基礎②の8章](/courses/basics-2/08-rows)で作った料理の表と同じです。`{{#each items as item}}` と書いて、取り出した1つの買う物に、`item` という名前を付けます。

題名と日にちの下に、`A3` から始まる表を足します。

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

作ってみると、5つの買う物に、値段と数が並びます。

値段が「90円」のように出るのは、`format='#,##0"円"'` と書いたからです。3桁ごとに `,` を入れて、後ろに「円」を付ける見せ方です。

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
      <column address="B:C" width="12"/>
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
