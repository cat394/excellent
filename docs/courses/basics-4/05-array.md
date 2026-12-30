---
outline: 2
---

# 5. 作る順番を移す

献立の下にある「作る順番」の値を、YAML に移します。

移すのは、`steps` です。5つの文字が並んだ、配列です。YAML では、配列をどう書くかを覚えます。

## 配列を YAML に書く {#step1}

YAML では、値の前に `-` を付けて、縦に並べます。

```yaml
  shop: 駅前のスーパー
steps: # [!code ++]
  - ごはんを炊く # [!code ++]
  - 味噌汁を作る # [!code ++]
  - 鮭を焼く # [!code ++]
  - 菜の花をゆでる # [!code ++]
  - 卵を焼く # [!code ++]
```

`-` の後ろにも、半角スペースを1つ入れます。

| | 書き方 |
|---|---|
| XML | `['ごはんを炊く', '味噌汁を作る']` |
| YAML | `- ごはんを炊く` のように、1行に1つずつ書く |

`[ ]` も `,` も要りません。値を足すときは、1行増やすだけです。

## XML から消す {#step2}

```xml
  {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15}
]}}
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}} // [!code --]
{{const items = [
```

`{{#each steps as step}}` は、そのままです。

作ってみると、作る順番も、前と同じように並びます。

## 遊んでみる {#play}

`- 卵を焼く` の下に、1行足してみてください。

```yaml
  - 菜の花をゆでる
  - 卵を焼く
  - お茶をいれる # [!code ++]
```

作る順番が、6つになります。

試し終わったら、元に戻しておきます。次は、[料理と買う物を移します](/courses/basics-4/06-items)。

::: details ここまでのコード
```yaml
# 春の献立.yaml
template: 今日の献立.xml
title: 今日の献立
meal:
  day: 4月5日
  people: 3
  shop: 駅前のスーパー
steps:
  - ごはんを炊く
  - 味噌汁を作る
  - 鮭を焼く
  - 菜の花をゆでる
  - 卵を焼く
```

```xml
<!-- 今日の献立.xml -->
<book>
  {{const dishes = [
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
    {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10},
    {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15}
  ]}}
  {{const items = [
    {name: '豆腐', price: 90, amount: 2},
    {name: '鮭（1切れ）', price: 220, amount: 3},
    {name: '菜の花', price: 180, amount: 1, season: true},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1},
    {name: 'りんご', price: 150, amount: 3}
  ]}}
  <head>
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
    </condition>
  </head>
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
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">買う物</cell>
    <cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th><th>金額</th><th>済み</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td condition="done">{{ item.name }}{{#if item.season}}（旬）{{/if}}</td>
        <td format='#,##0"円"' condition="done">{{ item.price }}</td>
        <td class="text-center" condition="done">{{ item.amount }}</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="done">=RC[-2]*RC[-1]</td>
        <td class="text-center" rule="done" condition="done"></td>
      </tr>
      {{/each}}
      <tr class="h-28 font-bold">
        <td></td>
        <td></td>
        <td class="text-center">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
        <td></td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
