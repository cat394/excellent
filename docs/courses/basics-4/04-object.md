---
outline: 2
---

# 4. 日にちと店を移す

「4月5日 3人分」と「4月5日 駅前のスーパー」に使っている値を、YAML に移します。前の章と同じで、できるブックは変わりません。

移すのは、`meal` です。日にち、人数、店の3つの値を持つ、オブジェクトです。YAML では、オブジェクトをどう書くかを覚えます。

## オブジェクトを YAML に書く {#step1}

YAML では、キーを縦に並べます。`春の献立.yaml` に、次の4行を足します。

```yaml
title: 今日の献立
meal: # [!code ++]
  day: 4月5日 # [!code ++]
  people: 3 # [!code ++]
  shop: 駅前のスーパー # [!code ++]
```

`meal:` の後ろには、何も書きません。その下に、**半角スペースを2つ**入れて、中のキーを書きます。右にずらしてあるので、`day`、`people`、`shop` が `meal` の中の値だと分かります。

| | 書き方 |
|---|---|
| XML | `{day: '4月5日', people: 3, shop: '駅前のスーパー'}` |
| YAML | `day: 4月5日` のように、1行に1つずつ書く |

3つのキーは、書き始めを縦にそろえます。すき間は、タブではなく半角スペースで作ります。

## XML から消す {#step2}

```xml
<book>
  {{const meal = {day: '4月5日', people: 3, shop: '駅前のスーパー'} }} // [!code --]
  {{const dishes = [
```

`{{ meal.day }}` や `{{ meal.shop }}` は、そのままです。取り出し方は、XML に書いたときと変わりません。

作ってみると、前と同じブックができます。

## 遊んでみる {#play}

`people` を `4` に変えて、作り直してみてください。「今日の献立」の題名の下が、「4月5日 4人分」になります。

試し終わったら、元に戻しておきます。次は、[作る順番を移します](/courses/basics-4/05-array)。

::: details ここまでのコード
```yaml
# 春の献立.yaml
template: 今日の献立.xml
title: 今日の献立
meal:
  day: 4月5日
  people: 3
  shop: 駅前のスーパー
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
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}}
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
