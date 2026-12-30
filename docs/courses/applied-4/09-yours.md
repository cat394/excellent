---
outline: 2
---

# 9. 自分のブックに書く

YAML をわざと書き間違えて、「ログ」シートの読み方を確かめます。そのあと、自分のブックにも `<param>` を書きます。

## 打ち間違えてみる {#play}

`春の献立.yaml` で、菜の花の `season` を、`seasn` と打ち間違えます。

```yaml
- name: 菜の花
  price: 180
  amount: 1
  season: true # [!code --]
  seasn: true # [!code ++]
```

作ってみると、菜の花の「（旬）」が消えます。「ログ」シートには、次の文が残ります。

- `「items」の3番目の「seasn」は、テンプレートの<param>にありません。`

「3番目」は、1 から数えた順番です。`items` の上から3番目の、菜の花の所を見ると、`seasn` が見つかります。

`<param>` がないときは、`season` を書いていないのと同じになり、この文は残りません。

試し終わったら、元に戻しておきます。

## ログの文と、直す所 {#log}

| ログの文 | 直す所 |
|---|---|
| `「title」がYAMLにありません。` | YAML に、`title` を書く |
| `「items」の3番目の「seasn」は、テンプレートの<param>にありません。` | YAML の、キーの名前を直す |
| `「dishes」の2番目の「minutes」は数値で書いてください: 十五分` | YAML の、値を数で書く |
| `<recipe-sheet>の「recipe」が渡されていません。` | XML の `<recipe-sheet>` に、`recipe` を書く |

ほかの文は、[困ったとき](/troubleshooting)の表で探せます。

## 自分のブックに書く {#mine}

YAML にキーを足したときは、`<book>` の `<head>` にも `<param>` を足します。たとえば、`meal` に「作る人」を足すときは、次のように書きます。

```yaml
meal:
  day: 4月5日
  people: 3
  shop: 駅前のスーパー
  cook: 父 # [!code ++]
```

```xml
<param name="meal" type="object">
  <param name="day"/>
  <param name="people" type="number"/>
  <param name="shop"/>
  <param name="cook"/> // [!code ++]
</param>
```

セルに名前を書くときは、`{{ meal.cook }}` と書きます。

自分だけが使う小さなブックなら、`<param>` を書かなくてもかまいません。YAML に書く値が増えてきたときや、ほかの人に YAML を書いてもらうときに、足してください。

## できあがり {#done}

**値を書き間違えたとき、直す所が「ログ」シートで分かるブックになりました。**

応用④で覚えたのは、次の4つです。

| | 書き方 | 章 |
|---|---|---|
| コンポーネントに渡す値を書く | `<component>` の `<head>` に `<param name="recipe" type="array"/>` | [3章](/courses/applied-4/03-recipe)、[4章](/courses/applied-4/04-others) |
| YAML の値を書く | `<book>` の `<head>` に `<param name="start" type="date"/>` | [5章](/courses/applied-4/05-book) |
| 中のキーを書く | `<param>` と `</param>` の間に、`<param>` を並べる | [6章](/courses/applied-4/06-object)、[7章](/courses/applied-4/07-list) |
| オプションの値にする | `<param>` に `value="false"` を足す | [8章](/courses/applied-4/08-default) |

忘れたら、この表から戻ってきてください。

## この先 {#next}

[コンポーネント①](/courses/component-1/01-open)では、このブックに絵を足しながら、コンポーネントの中でのファイルの場所の書き方を覚えます。[コンポーネント②](/courses/component-2/01-open)では、シートごとに色を変えながら、コンポーネントの中での色や見た目の決まりを覚えます。

グラフを作りたいときは、[グラフのコース](/courses/chart/01-open)、写真や予定を並べた冊子を作りたいときは、[見せ方のコース](/courses/layout/01-open)に進みます。

## 完成したコード {#full}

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
      <param name="picture"/>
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
  <recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}"/>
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
  </head>
  <page-sheet title="{{ name }}" columns="2">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A2" colspan="2" class="text-center">かかる時間 {{ minutes }}分</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each recipe as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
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
  </head>
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]">{{ text }}</cell>
</component>
```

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
memos:
  - 味噌汁の豆腐は、小さめに切る
  - 鮭にふる塩は、少なめにする
  - 菜の花は、多めに買う
```
