---
outline: 2
---

# 3. ごはんの作り方を YAML に書く

「ごはん」のシートに入れる、作り方の文を用意します。この章では、次の3つの文を YAML に書きます。

1. 米を洗い、30分ほど水につける
2. 沸くまで強火、沸いたら弱火で10分炊く
3. 火を止めて、10分蒸らす

シートは次の章から作るので、できるブックは、まだ変わりません。

## どこに書くかを決める {#where}

ごはんの値は、もう `dishes` の中にあります。

```yaml
- picture: images/gohan.png
  name: ごはん
  minutes: 60
```

絵、名前、時間の3つの値を持つ、1つのオブジェクトです。作り方も「ごはん」についての値なので、同じオブジェクトの中に書きます。キーの名前は、`recipe`（レシピ）にします。

## 3つの文を配列にする {#array}

`picture` や `name` には、値が1つだけありました。作り方の文は、3つあります。同じ種類の値を順番に並べるので、[配列](/courses/basics-4/05-array)にします。

`minutes` の下に、次の4行を足します。

```yaml
- picture: images/gohan.png
  name: ごはん
  minutes: 60
  recipe: # [!code ++]
    - 米を洗い、30分ほど水につける # [!code ++]
    - 沸くまで強火、沸いたら弱火で10分炊く # [!code ++]
    - 火を止めて、10分蒸らす # [!code ++]
```

- `recipe:` の書き始めは、`minutes` とそろえます。
- 文は、1つずつ `-` を付けて、縦に並べます。書き始めは、`recipe` より半角スペース2つ分、右にします。

右にずらしてあるので、3つの文が `recipe` の値だと分かります。

## できた形を見る {#shape}

ごはんのオブジェクトは、次の形になりました。

```js
{
  picture: 'images/gohan.png',
  name: 'ごはん',
  minutes: 60,
  recipe: [
    '米を洗い、30分ほど水につける',
    '沸くまで強火、沸いたら弱火で10分炊く',
    '火を止めて、10分蒸らす'
  ]
}
```

4つのキーと、その値を見比べます。

| キー | 値 | 値の種類 |
|---|---|---|
| `picture` | `'images/gohan.png'` | 文字 |
| `name` | `'ごはん'` | 文字 |
| `minutes` | `60` | 数 |
| `recipe` | 3つの文を並べた `[ ]` | 配列 |

キーは、値に付けた名前です。値には、文字や数のほかに、`recipe` のような配列も使えます。

作ってみると、前と同じ3枚のシートができます。

次は、[ごはんのシートを足します](/courses/applied-1/04-rice)。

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
    <var name="--ink" value="#316745"/>
    <var name="--main" value="#E2EEDA"/>
    <var name="--line" value="#CFCCC2"/>
    <class name="t-title" value="text-16 text-center align-middle h-45"/>
    <class name="t-table" value="align-middle border border-[--line]"/>
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]"/>
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
    </condition>
    <condition name="weekend">
      <highlight formula-r1c1="=WEEKDAY(RC1,2)>5" class="bg-[--main]"/>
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
    <cell address="A1" colspan="3" class="t-title">{{ title }}</cell>
    <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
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
    <table address="A+2" class="t-table">
      <tr class="t-head">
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
    <cell address="A1" colspan="5" class="t-title">買う物</cell>
    <cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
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
    <cell address="A1" colspan="2" class="t-title">一週間の予定</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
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
</book>
```
:::
