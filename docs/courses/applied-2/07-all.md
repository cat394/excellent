---
outline: 2
---

# 7. 全部のシートで使う

残りの3か所のタイトルも、`<page-title>` に変えます。終わると、タイトルの `<cell>` は、`page-title.xml` に書いた1つだけになります。

## 「今日の献立」のタイトルを変える {#today}

タイトルの文字は YAML の `title` の値、広げる列の数は3です。

```xml
</head>
<cell address="A1" colspan="3" class="t-title">{{ title }}</cell> // [!code --]
<page-title text="{{ title }}" columns="3"/> // [!code ++]
<cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell>
```

`text="{{ title }}"` のように書くと、YAML の `title` の値を渡せます。

`page-title.xml` の中に、直接 `{{ title }}` と書くことはできません。**コンポーネントの中で使えるのは、渡した値だけだからです。** YAML の値をコンポーネントで使いたいときは、属性に書いて渡します。

## 「一週間の予定」のタイトルを変える {#week}

タイトルの文字は「一週間の予定」、広げる列の数は2です。

```xml
</head>
<cell address="A1" colspan="2" class="t-title">一週間の予定</cell> // [!code --]
<page-title text="一週間の予定" columns="2"/> // [!code ++]
<table address="A3" class="t-table">
```

## 作り方のシートのタイトルを変える {#recipe}

タイトルの文字は料理の名前、広げる列の数は2です。

```xml
</head>
<cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell> // [!code --]
<page-title text="{{ dish.name }}" columns="2"/> // [!code ++]
<cell address="A2" colspan="2" class="text-center">かかる時間 {{ dish.minutes }}分</cell>
```

`dish.name` は、`{{#each dishes as dish}}` で取り出した料理の名前です。くり返しの中の値も、同じように渡せます。

## シートごとに渡した値を見る {#rounds}

8枚のシートのタイトルは、どれも `page-title.xml` から作られます。

| シート | `text` に入る値 | `columns` に入る値 |
|---|---|---|
| 今日の献立 | 今日の献立 | 3 |
| 買う物 | 買う物 | 5 |
| 一週間の予定 | 一週間の予定 | 2 |
| ごはん | ごはん | 2 |
| 豆腐の味噌汁 | 豆腐の味噌汁 | 2 |
| 焼き鮭 | 焼き鮭 | 2 |
| 菜の花のおひたし | 菜の花のおひたし | 2 |
| だし巻き卵 | だし巻き卵 | 2 |

次は、最後の章です。[タイトルの見た目を変えます](/courses/applied-2/08-look)。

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
  {{import 'components/page-title.xml'}}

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
      <case formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
    </condition>
    <condition name="weekend">
      <case formula-r1c1="=WEEKDAY(RC1,2)>5" class="bg-[--main]"/>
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
    <page-title text="{{ title }}" columns="3"/>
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
    <page-title text="買う物" columns="5"/>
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
    <page-title text="一週間の予定" columns="2"/>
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
  {{#each dishes as dish}}
  <sheet name="{{ dish.name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <page-title text="{{ dish.name }}" columns="2"/>
    <cell address="A2" colspan="2" class="text-center">かかる時間 {{ dish.minutes }}分</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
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

```xml
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```
:::
