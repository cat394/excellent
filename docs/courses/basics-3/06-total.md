---
outline: 2
---

# 6. 合計を出す

表のいちばん下に、合計の行を足します。

```sheet 3
| 買う物 | 値段 | 数 | 金額 |
| 豆腐 | 90円 | 2 | 180円 |
| 鮭（1切れ） | 220円 | 3 | 660円 |
| 菜の花 | 180円 | 1 | 180円 |
| 卵（10個） | 280円 | 1 | 280円 |
| ねぎ | 120円 | 1 | 120円 |
| <i class="added"></i> | | **合計** | **1,420円** |
```

緑の行が、足す行です。見出しと買う物の行は、もうできています。

## 合計の行を書く {#step1}

合計の式は、[基礎②の9章](/courses/basics-2/09-total)と同じです。今度の表も、1つ目の買う物は4行目にあり、最後の買う物は、合計の1つ上にあります。

ただし、合計の行は1回だけ出すので、くり返しの外、`{{/each}}` の下に書きます。

```xml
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
```

作ってみると、合計は1,420円です。

`font-bold` は、文字を太くするクラスです。

式は、献立の合計とまったく同じです。`R4C` も `R[-1]C` も、合計のセルと同じ列を見ます。献立では時間の列、買う物では金額の列を足しています。

## 遊んでみる {#play}

`items` から、ねぎの1行を消してみてください。消すと卵が最後になるので、卵の行の終わりの `,` も消します。合計の行が1つ上がって、1,300円になります。

試し終わったら、元に戻しておきます。次は、[旬の物に印を付けます](/courses/basics-3/07-if)。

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
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">買う物</cell>
    <cell address="A2" colspan="4" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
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
