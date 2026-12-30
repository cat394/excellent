---
outline: 2
---

# 6. 料理と買う物を移す

XML に残っている値は、献立の表に出す `dishes` と、買う物の表に出す `items` です。この2つを移すと、値は全部 YAML に集まります。

どちらも、オブジェクトの配列でした。4章のオブジェクトと、5章の配列の書き方を、組み合わせます。

## 料理を移す {#step1}

`-` で1つの料理を始めて、その中にキーを縦に並べます。

```yaml
  - 卵を焼く
dishes: # [!code ++]
  - picture: images/gohan.png # [!code ++]
    name: ごはん # [!code ++]
    minutes: 60 # [!code ++]
  - picture: images/misoshiru.png # [!code ++]
    name: 豆腐の味噌汁 # [!code ++]
    minutes: 15 # [!code ++]
  - picture: images/yakizake.png # [!code ++]
    name: 焼き鮭 # [!code ++]
    minutes: 20 # [!code ++]
  - picture: images/nanohana.png # [!code ++]
    name: 菜の花のおひたし # [!code ++]
    minutes: 10 # [!code ++]
  - picture: images/dashimaki.png # [!code ++]
    name: だし巻き卵 # [!code ++]
    minutes: 15 # [!code ++]
```

`-` は、料理が1つ始まる印です。2つ目からのキーは、`picture` の `p` の下に、書き始めをそろえます。

| | 1つの料理の書き方 |
|---|---|
| XML | `{picture: 'images/gohan.png', name: 'ごはん', minutes: 60}` |
| YAML | `- picture: images/gohan.png` で始めて、その下に `name` と `minutes` を書く |

XML からは、`dishes` を消します。

```xml
<book>
  {{const dishes = [ // [!code --]
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60}, // [!code --]
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15}, // [!code --]
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20}, // [!code --]
    {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10}, // [!code --]
    {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15} // [!code --]
  ]}} // [!code --]
  {{const items = [
```

作ってみると、「今日の献立」に、前と同じ5品が並びます。

## 買う物を移す {#step2}

`items` も、同じ書き方です。

```yaml
    name: だし巻き卵
    minutes: 15
items: # [!code ++]
  - name: 豆腐 # [!code ++]
    price: 90 # [!code ++]
    amount: 2 # [!code ++]
  - name: 鮭（1切れ） # [!code ++]
    price: 220 # [!code ++]
    amount: 3 # [!code ++]
  - name: 菜の花 # [!code ++]
    price: 180 # [!code ++]
    amount: 1 # [!code ++]
    season: true # [!code ++]
  - name: 卵（10個） # [!code ++]
    price: 280 # [!code ++]
    amount: 1 # [!code ++]
  - name: ねぎ # [!code ++]
    price: 120 # [!code ++]
    amount: 1 # [!code ++]
  - name: りんご # [!code ++]
    price: 150 # [!code ++]
    amount: 3 # [!code ++]
```

菜の花には、`season: true` も書きます。真偽値の書き方は、XML のときと同じです。

XML からは、`items` を消します。

```xml
<book>
  {{const items = [ // [!code --]
    {name: '豆腐', price: 90, amount: 2}, // [!code --]
    {name: '鮭（1切れ）', price: 220, amount: 3}, // [!code --]
    {name: '菜の花', price: 180, amount: 1, season: true}, // [!code --]
    {name: '卵（10個）', price: 280, amount: 1}, // [!code --]
    {name: 'ねぎ', price: 120, amount: 1}, // [!code --]
    {name: 'りんご', price: 150, amount: 3} // [!code --]
  ]}} // [!code --]
  <head>
```

## 値がなくなった XML {#done}

作ってみると、2枚のシートは、前と同じです。

XML には `{{const}}` が1つもなくなり、`<book>` のすぐ下から、`<head>` が始まるようになりました。値は全部 YAML に、形は全部 XML にあります。

## 遊んでみる {#play}

`items` に、買う物を1つ足してみてください。

```yaml
  - name: りんご
    price: 150
    amount: 3
  - name: 牛乳 # [!code ++]
    price: 230 # [!code ++]
    amount: 1 # [!code ++]
```

行が増えて、合計が 2,100円になります。

試し終わったら、元に戻しておきます。次は、[色に名前を付けます](/courses/basics-4/07-var)。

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
dishes:
  - picture: images/gohan.png
    name: ごはん
    minutes: 60
  - picture: images/misoshiru.png
    name: 豆腐の味噌汁
    minutes: 15
  - picture: images/yakizake.png
    name: 焼き鮭
    minutes: 20
  - picture: images/nanohana.png
    name: 菜の花のおひたし
    minutes: 10
  - picture: images/dashimaki.png
    name: だし巻き卵
    minutes: 15
items:
  - name: 豆腐
    price: 90
    amount: 2
  - name: 鮭（1切れ）
    price: 220
    amount: 3
  - name: 菜の花
    price: 180
    amount: 1
    season: true
  - name: 卵（10個）
    price: 280
    amount: 1
  - name: ねぎ
    price: 120
    amount: 1
  - name: りんご
    price: 150
    amount: 3
```

```xml
<!-- 今日の献立.xml -->
<book>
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
