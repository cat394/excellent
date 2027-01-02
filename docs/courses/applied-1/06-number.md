---
outline: 2
---

# 6. ごはんの作り方に番号を付ける

空けておいた「順番」の列に、1、2、3 と番号を入れます。

```sheet 3
| 順番 | 作り方 |
| 1 | 米を洗い、30分ほど水につける |
| 2 | 沸くまで強火、沸いたら弱火で10分炊く |
| 3 | 火を止めて、10分蒸らす |
```

番号を YAML に書いておくと、途中に文を1つ足したとき、その下の番号を全部直すことになります。番号は、excellent に付けてもらいます。

## くり返しの番号を取り出す {#index}

#eachブロックは、値と一緒に、その値の番号も取り出せます。`as step` の後ろに、`,` と、番号に付ける名前を書きます。ここでは、`i` という名前にします。

受け取った番号を、「順番」の列に書いてみましょう。

```xml
{{#each dishes[0].recipe as step}} // [!code --]
{{#each dishes[0].recipe as step, i}} // [!code ++]
<tr class="h-24">
  <td></td> // [!code --]
  <td class="text-center">{{ i }}</td> // [!code ++]
  <td>{{ step }}</td>
</tr>
{{/each}}
```

ブックを作ってみると、番号が入りました。ただし、1、2、3 ではなく、0、1、2 です。`steps[0]` と書いたときと同じで、配列の番号は 0 から始まるからです。

## 番号を 1 から始める {#plus}

そこで、`i` に 1 を足します。`{{ }}` の中には、計算の式も書けます。

```xml
<td class="text-center">{{ i }}</td> // [!code --]
<td class="text-center">{{ i + 1 }}</td> // [!code ++]
```

| | `i` | `{{ i + 1 }}` | `{{ step }}` |
|---|---|---|---|
| 1回目 | 0 | 1 | 米を洗い、30分ほど水につける |
| 2回目 | 1 | 2 | 沸くまで強火、沸いたら弱火で10分炊く |
| 3回目 | 2 | 3 | 火を止めて、10分蒸らす |

ブックを作ってみると、「順番」の列に、1 から 3 までの番号が入ります。

## 遊んでみる {#play}

`春の献立.yaml` の、ごはんの作り方の途中に、文を1つ足してみましょう。

```yaml
recipe:
  - 米を洗い、30分ほど水につける
  - 水を切って、鍋に入れる # [!code ++]
  - 沸くまで強火、沸いたら弱火で10分炊く
  - 火を止めて、10分蒸らす
```

行が4つになり、番号も 1 から 4 までになります。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[ほかの料理の作り方も書きます](/courses/applied-1/07-others)。

::: details ここまでのコード
```yaml
# 春の献立.yaml
template: 今日の献立.xml
title: 今日の献立
start: 2027-04-05
end: 2027-04-11
plan:
  - date: 2027-04-05
    dish: 焼き鮭
  - date: 2027-04-06
    dish: 菜の花のおひたし
  - date: 2027-04-07
    dish: だし巻き卵
  - date: 2027-04-09
    dish: 菜の花のおひたし
  - date: 2027-04-10
    dish: 焼き鮭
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
    recipe:
      - 米を洗い、30分ほど水につける
      - 沸くまで強火、沸いたら弱火で10分炊く
      - 火を止めて、10分蒸らす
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
      <case formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
    </condition>
    <condition name="weekend">
      <case formula-r1c1="=WEEKDAY(RC1,2)>5" class="bg-[#F8E4E4]"/>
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
    <table address="A3" class="align-middle border">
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
    <table address="A+2" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>料理を作る順番</th>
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
    <table address="A3" class="align-middle border">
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
  <sheet name="一週間の予定">
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">一週間の予定</cell>
    <table address="A3" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>日付</th><th>おかず</th>
      </tr>
      {{#each dates(start, end) as day}}
      <tr class="h-24 text-center">
        <td type="date" format="m/d([$-411]aaa)" condition="weekend">{{ day }}</td>
        <td condition="weekend">{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  <sheet name="{{ dishes[0].name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ dishes[0].name }}</cell>
    <table address="A3" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each dishes[0].recipe as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
