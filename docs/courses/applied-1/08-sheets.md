---
outline: 2
---

# 8. 料理の数だけシートを作る

「ごはん」のシートを、料理の数だけ増やします。この章が終わると、ブックのシートは8枚になります。

| | シート |
|---|---|
| 1〜3枚目 | 今日の献立、買う物、一週間の予定 |
| 4〜8枚目 | ごはん、豆腐の味噌汁、焼き鮭、菜の花のおひたし、だし巻き卵 |

前の章で、`dishes[0]` の番号を変えると、ほかの料理のシートになりました。どのシートも形は同じで、違うのは番号だけです。そこで、`{{#each}}` で `dishes` から料理を1つずつ取り出して、シートを作ります。[基礎②の8章](/courses/basics-2/08-rows)で、献立の表の行を作ったときと同じ書き方です。

ただし、料理を1つ取り出すたびに作るものが違います。

| | #eachブロックで囲むもの | 増えるもの |
|---|---|---|
| 基礎②の8章 | `<tr>` | 行 |
| この章 | `<sheet>` | シート |

## シートをくり返しで囲む {#step1}

4つ目の `<sheet>` を、`{{#each dishes as dish}}` と `{{/each}}` で囲みます。

```xml
  </sheet>
  {{#each dishes as dish}} // [!code ++]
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
  {{/each}} // [!code ++]
</book>
```

`dish` には、料理のオブジェクトが1つずつ入ります。

## シートの値を料理ごとに変える {#step2}

囲んだ中の `dishes[0]` を、3か所とも `dish` に変えます。

```xml
{{#each dishes as dish}}
<sheet name="{{ dishes[0].name }}"> // [!code --]
<sheet name="{{ dish.name }}"> // [!code ++]
  <head>
    <column address="A" width="8"/>
    <column address="B" width="56"/>
    <print paper="a4" fit-width="1" center="horizontal"/>
  </head>
  <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ dishes[0].name }}</cell> // [!code --]
  <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ dish.name }}</cell> // [!code ++]
  <table address="A3" class="align-middle border">
    <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
      <th>順番</th><th>作り方</th>
    </tr>
    {{#each dishes[0].recipe as step, i}} // [!code --]
    {{#each dish.recipe as step, i}} // [!code ++]
    <tr class="h-24">
      <td class="text-center">{{ i + 1 }}</td>
      <td>{{ step }}</td>
    </tr>
    {{/each}}
```

中には、もう1つ #eachブロックがあります。[基礎④の8章](/courses/basics-4/08-plan)で使った、くり返しの中のくり返しです。

| 書いたもの | 1つずつ取り出すもの | 作るもの |
|---|---|---|
| 外側の `{{#each dishes as dish}}` | 料理 | シート |
| 内側の `{{#each dish.recipe as step, i}}` | その料理の作り方 | 行 |

## シートができる流れを見る {#rounds}

| | `dish.name` | できるシート | 1行目の作り方 |
|---|---|---|---|
| 1回目 | ごはん | ごはん | 米を洗い、30分ほど水につける |
| 2回目 | 豆腐の味噌汁 | 豆腐の味噌汁 | だしを温め、切った豆腐を入れる |
| 3回目 | 焼き鮭 | 焼き鮭 | 鮭に塩をふり、10分おく |
| 4回目 | 菜の花のおひたし | 菜の花のおひたし | 菜の花を1分ゆでる |
| 5回目 | だし巻き卵 | だし巻き卵 | 卵をとき、だしを混ぜる |

ブックを作ってみると、「一週間の予定」の右に、5枚のシートが並びます。

## 遊んでみる {#play}

`春の献立.yaml` の、`items:` のすぐ上に、おにぎりを足してみましょう。絵は、ごはんのものを借ります。

```yaml
      - 少し休ませてから切る
  - picture: images/gohan.png # [!code ++]
    name: おにぎり # [!code ++]
    minutes: 5 # [!code ++]
    recipe: # [!code ++]
      - ごはんに塩をふって握る # [!code ++]
      - のりを巻く # [!code ++]
items:
```

「今日の献立」の表に、おにぎりの行が増えます。「おにぎり」のシートも増えます。XML は、どこも直していません。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[料理にかかる時間を書きます](/courses/applied-1/09-minutes)。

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
    recipe:
      - だしを温め、切った豆腐を入れる
      - 火を止めて、味噌をとく
      - 刻んだねぎを散らす
  - picture: images/yakizake.png
    name: 焼き鮭
    minutes: 20
    recipe:
      - 鮭に塩をふり、10分おく
      - 出てきた水をふき取る
      - 両面を、中に火が通るまで焼く
  - picture: images/nanohana.png
    name: 菜の花のおひたし
    minutes: 10
    recipe:
      - 菜の花を1分ゆでる
      - 冷たい水にとり、水気をしぼる
      - だしとしょうゆにひたす
  - picture: images/dashimaki.png
    name: だし巻き卵
    minutes: 15
    recipe:
      - 卵をとき、だしを混ぜる
      - 3回に分けて焼きながら巻く
      - 少し休ませてから切る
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
  {{#each dishes as dish}}
  <sheet name="{{ dish.name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ dish.name }}</cell>
    <table address="A3" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each dish.recipe as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  {{/each}}
</book>
```
:::
