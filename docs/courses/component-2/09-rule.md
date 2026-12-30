---
outline: 2
---

# 9. 担当を選べるようにする

作り方の表に「担当」の列を足して、だれが作るかを、セルの ▼ から選べるようにします。担当のセルは、はじめは空です。たとえば、「ごはん」のシートで担当を選ぶと、次のようになります。

| 順番 | 作り方 | 担当 |
|---|---|---|
| 1 | 米を洗い、30分ほど水につける | 母 |
| 2 | 沸くまで強火、沸いたら弱火で10分炊く | 父 |
| 3 | 火を止めて、10分蒸らす | 子 |

選べる名前は、YAML に書いた「父」「母」「子」です。

## 名前を YAML に書く {#yaml}

`春の献立.yaml` のいちばん下に、`members` という配列を足します。

```yaml
memos:
  - 味噌汁の豆腐は、小さめに切る
  - 鮭にふる塩は、少なめにする
  - 菜の花は、多めに買う
members: # [!code ++]
  - 父 # [!code ++]
  - 母 # [!code ++]
  - 子 # [!code ++]
```

`今日の献立.xml` に、`members` の `<param>` を足します。

```xml
<param name="memos" type="array"/>
<param name="members" type="array"/> // [!code ++]
<param name="meal" type="object">
```

## members を渡す {#pass}

YAML の値は、コンポーネントの中に届きません。`<recipe-sheet>` に渡します。

```xml
<recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}" picture="{{ dish.picture }}"/> // [!code --]
<recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}" picture="{{ dish.picture }}" members="{{ members }}"/> // [!code ++]
```

`recipe-sheet.xml` にも、受け取る `<param>` を足します。

```xml
<param name="picture" type="path"/>
<param name="members" type="array"/> // [!code ++]
<var name="--step" value="#8A4B12"/>
```

## 担当の列を足す {#column}

表に列が1つ増えるので、題名や、下の写真のセルを広げる列の数も、2から3に変えます。

```xml
<page-sheet title="{{ name }}" columns="2"> // [!code --]
<page-sheet title="{{ name }}" columns="3"> // [!code ++]
  <head>
    <column address="A" width="8"/>
    <column address="B" width="56"/>
    <column address="C" width="12"/> // [!code ++]
    <print paper="a4" fit-width="1" center="horizontal"/>
  </head>
  <cell address="A2" colspan="2" class="text-center text-[--step]">かかる時間 {{ minutes }}分</cell> // [!code --]
  <cell address="A2" colspan="3" class="text-center text-[--step]">かかる時間 {{ minutes }}分</cell> // [!code ++]
  <table address="A3" class="t-table">
    <tr class="t-head">
      <th>順番</th><th>作り方</th> // [!code --]
      <th>順番</th><th>作り方</th><th>担当</th> // [!code ++]
    </tr>
    {{#each recipe as step, i}}
    <tr class="h-24">
      <td class="t-number">{{ i + 1 }}</td>
      <td>{{ step }}</td>
      <td class="text-center"></td> // [!code ++]
    </tr>
    {{/each}}
  </table>
  <cell address="A+2" colspan="2"><img src="{{ picture }}" height="6"/></cell> // [!code --]
  <cell address="A+2" colspan="3"><img src="{{ picture }}" height="6"/></cell> // [!code ++]
</page-sheet>
```

## 選べる値を書く {#rule}

`<rule>` も、`<component>` の `<head>` に書けます。

```xml
  <class name="t-number" value="text-center font-bold text-[--step]"/>
  <rule name="person" type="list"> // [!code ++]
    {{#each members as member}} // [!code ++]
    <option>{{ member }}</option> // [!code ++]
    {{/each}} // [!code ++]
  </rule> // [!code ++]
</head>
```

[基礎③の8章](/courses/basics-3/08-rule)では、`<option>` に「済」と直接書きました。ここでは、`{{#each}}` を使って、渡した `members` の数だけ `<option>` を作ります。

コンポーネントの `<rule>` の中では、渡した値を使えます。`<condition>` の中でも使えます。

担当のセルに、`rule="person"` を足します。

```xml
  <td>{{ step }}</td>
  <td class="text-center"></td> // [!code --]
  <td class="text-center" rule="person"></td> // [!code ++]
</tr>
```

作ってみると、作り方の6枚のシートで、担当のセルを選ぶと ▼ が出て、父、母、子から選べます。

`person` という名前を使えるのは、`recipe-sheet.xml` の中だけです。`今日の献立.xml` で `person` という `<rule>` を作っても、混ざりません。

次は、[囲んだ中身の色を調べます](/courses/component-2/10-slot)。

::: details ここまでのコード
```yaml
# 春の献立.yaml
template: ../今日の献立.xml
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
  - picture: ../images/gohan.png
    name: ごはん
    minutes: 60
    recipe:
      - 米を洗い、30分ほど水につける
      - 沸くまで強火、沸いたら弱火で10分炊く
      - 火を止めて、10分蒸らす
  - picture: ../images/misoshiru.png
    name: 豆腐の味噌汁
    minutes: 15
    recipe:
      - だしを温め、切った豆腐を入れる
      - 火を止めて、味噌をとく
      - 刻んだねぎを散らす
  - picture: ../images/yakizake.png
    name: 焼き鮭
    minutes: 20
    recipe:
      - 鮭に塩をふり、10分おく
      - 出てきた水をふき取る
      - 両面を、中に火が通るまで焼く
  - picture: ../images/nanohana.png
    name: 菜の花のおひたし
    minutes: 10
    recipe:
      - 菜の花を1分ゆでる
      - 冷たい水にとり、水気をしぼる
      - だしとしょうゆにひたす
  - picture: ../images/dashimaki.png
    name: だし巻き卵
    minutes: 15
    recipe:
      - 卵をとき、だしを混ぜる
      - 3回に分けて焼きながら巻く
      - 少し休ませてから切る
  - name: りんご
    minutes: 5
    recipe:
      - よく洗い、8つに切る
      - 芯を取る
      - 塩水に1分つける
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
memos:
  - 味噌汁の豆腐は、小さめに切る
  - 鮭にふる塩は、少なめにする
  - 菜の花は、多めに買う
members:
  - 父
  - 母
  - 子
```

```xml
<!-- 今日の献立.xml -->
<book>
  <head>
    <import src="components/page-sheet.xml"/>
    <import src="components/recipe-sheet.xml"/>
    <param name="title"/>
    <param name="start" type="date"/>
    <param name="end" type="date"/>
    <param name="steps" type="array"/>
    <param name="memos" type="array"/>
    <param name="members" type="array"/>
    <param name="meal" type="object">
      <param name="day"/>
      <param name="people" type="number"/>
      <param name="shop"/>
    </param>
    <param name="plan" type="array">
      <param name="date" type="date"/>
      <param name="dish"/>
    </param>
    <param name="dishes" type="array">
      <param name="picture" type="path" value="images/no-picture.png"/>
      <param name="name"/>
      <param name="minutes" type="number"/>
      <param name="recipe" type="array"/>
    </param>
    <param name="items" type="array">
      <param name="name"/>
      <param name="price" type="number"/>
      <param name="amount" type="number"/>
      <param name="season" type="boolean" value="false"/>
    </param>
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
  <page-sheet title="{{ title }}" columns="3">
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
  </page-sheet>
  <page-sheet title="買う物" columns="5">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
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
  </page-sheet>
  <page-sheet title="一週間の予定" columns="2">
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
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
  </page-sheet>
  {{#each dishes as dish}}
  <recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}" picture="{{ dish.picture }}" members="{{ members }}"/>
  {{/each}}
  <page-sheet title="メモ" columns="1">
    <head>
      <column address="A" width="60"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>次に作るときのために</th>
      </tr>
      {{#each memos as memo}}
      <tr class="h-24">
        <td>{{ memo }}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
</book>
```

```xml
<!-- components/recipe-sheet.xml -->
<component>
  <head>
    <import src="page-sheet.xml"/>
    <param name="name"/>
    <param name="minutes" type="number"/>
    <param name="recipe" type="array"/>
    <param name="picture" type="path"/>
    <param name="members" type="array"/>
    <var name="--step" value="#8A4B12"/>
    <var name="--ink" value="#8A4B12"/>
    <var name="--main" value="#FBEBD3"/>
    <var name="--title-color" value="#8A4B12"/>
    <class name="t-number" value="text-center font-bold text-[--step]"/>
    <rule name="person" type="list">
      {{#each members as member}}
      <option>{{ member }}</option>
      {{/each}}
    </rule>
  </head>
  <page-sheet title="{{ name }}" columns="3">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <column address="C" width="12"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A2" colspan="3" class="text-center text-[--step]">かかる時間 {{ minutes }}分</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>順番</th><th>作り方</th><th>担当</th>
      </tr>
      {{#each recipe as step, i}}
      <tr class="h-24">
        <td class="t-number">{{ i + 1 }}</td>
        <td>{{ step }}</td>
        <td class="text-center" rule="person"></td>
      </tr>
      {{/each}}
    </table>
    <cell address="A+2" colspan="3"><img src="{{ picture }}" height="6"/></cell>
  </page-sheet>
</component>
```

```xml
<!-- components/page-sheet.xml -->
<component>
  <head>
    <import src="page-title.xml"/>
    <param name="title"/>
    <param name="columns" type="number"/>
  </head>
  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
    <slot/>
  </sheet>
</component>
```

```xml
<!-- components/page-title.xml -->
<component>
  <head>
    <param name="text"/>
    <param name="columns" type="number"/>
    <var name="--title" value="--title-color, #316745"/>
  </head>
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--title]"><img src="mark.png" height="1.2"/>{{ text }}</cell>
</component>
```
:::
