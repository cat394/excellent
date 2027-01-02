---
outline: 2
---

# 5. ごはんの作り方を表に並べる

「ごはん」のタイトルの下に、次の表を足します。

```sheet 3
| 順番 | 作り方 |
|  | 米を洗い、30分ほど水につける |
|  | 沸くまで強火、沸いたら弱火で10分炊く |
|  | 火を止めて、10分蒸らす |
```

この章では、作り方の文だけを入れます。左の「順番」の列は空けておいて、次の章で番号を入れます。

## ごはんの作り方を取り出す {#pick}

3章で書いた `recipe` は、ごはんのオブジェクトの中にあります。名前と同じように、キーを付けて取り出します。

| 書いたもの | 取り出す値 |
|---|---|
| `dishes[0].name` | `'ごはん'` |
| `dishes[0].recipe` | `['米を洗い、30分ほど水につける', '沸くまで強火、沸いたら弱火で10分炊く', '火を止めて、10分蒸らす']` |

`dishes[0].recipe` は配列なので、`steps` や `items` と同じように、#eachブロックで値を1つずつ取り出せます。

## ごはんの作り方の表を足す {#step1}

タイトルの `<cell>` の下に、`<table>` を足します。

```xml
  <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ dishes[0].name }}</cell>
  <table address="A3" class="align-middle border"> // [!code ++]
    <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code ++]
      <th>順番</th><th>作り方</th> // [!code ++]
    </tr> // [!code ++]
    {{#each dishes[0].recipe as step}} // [!code ++]
    <tr class="h-24"> // [!code ++]
      <td></td> // [!code ++]
      <td>{{ step }}</td> // [!code ++]
    </tr> // [!code ++]
    {{/each}} // [!code ++]
  </table> // [!code ++]
</sheet>
```

`{{#each dishes[0].recipe as step}}` は、「`dishes[0].recipe` の値を1つずつ取り出して、`step` という名前を付ける」という意味です。

| | `step` | できる行 |
|---|---|---|
| 1回目 | 米を洗い、30分ほど水につける | `<td></td><td>米を洗い、30分ほど水につける</td>` |
| 2回目 | 沸くまで強火、沸いたら弱火で10分炊く | `<td></td><td>沸くまで強火、沸いたら弱火で10分炊く</td>` |
| 3回目 | 火を止めて、10分蒸らす | `<td></td><td>火を止めて、10分蒸らす</td>` |

ブックを作ってみると、「ごはん」のシートに、3行の表ができます。

次は、[ごはんの作り方に番号を付けます](/courses/applied-1/06-number)。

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
      {{#each dishes[0].recipe as step}}
      <tr class="h-24">
        <td></td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
