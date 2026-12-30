---
outline: 2
---

# 13. 自分の献立帖に変える

作り方のシートの題名の下に、「かかる時間 60分」のように、作る時間を書きます。1枚だけ印刷して台所に貼ったときも、時間が分かります。

これで、基礎⑤のブックは完成です。そのあと、YAML をもう1つ作って、自分の家の献立帖を作ります。使うのは、ここまでに覚えたことだけです。

## かかる時間を書く {#step1}

時間は、YAML の `dishes` に `minutes` として書いてあります。この `minutes` を `recipe-sheet.xml` に渡して、A2 のセルに書きます。

`recipe-sheet.xml` に、受け取る値と、セルを足します。

```xml
<component>
  <head>
    <import src="page-sheet.xml"/>
    <param name="name"/>
    <param name="minutes" type="number"/> // [!code ++]
    <param name="recipe" type="array"/>
  </head>
  <page-sheet title="{{ name }}" columns="2">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A2" colspan="2" class="text-center">かかる時間 {{ minutes }}分</cell> // [!code ++]
    <table address="A3" class="t-table">
```

`今日の献立.xml` で、`minutes` を渡します。

```xml
{{#each dishes as dish}}
<recipe-sheet name="{{ dish.name }}" recipe="{{ dish.recipe }}"/> // [!code --]
<recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}"/> // [!code ++]
{{/each}}
```

作ってみると、5枚のシートに、時間が入ります。

| シート | A2 のセル |
|---|---|
| ごはん | かかる時間 60分 |
| 豆腐の味噌汁 | かかる時間 15分 |
| 焼き鮭 | かかる時間 20分 |
| 菜の花のおひたし | かかる時間 10分 |
| だし巻き卵 | かかる時間 15分 |

`recipe-sheet.xml` は1つなので、直したのも1回だけです。

## 自分の献立帖を作る {#mine}

`春の献立.yaml` を同じフォルダーにコピーして、名前を `わが家の献立.yaml` に変えます。書き換えるのは、コピーしたほうです。

- `dishes` を、自分の家の料理にする。作り方は、`recipe` に書く。絵は、`images` フォルダーに入れて、`picture` に名前を書く。
- `start`、`end`、`plan` を、今週の日付とおかずにする。
- `title`、`meal`、`steps`、`items` を、今日の分にする。

「ブックを作る」で `わが家の献立.yaml` を選ぶと、`わが家の献立.xlsx` ができます。料理を8品書けば、作り方のシートは8枚になります。書き間違えた所は、「ログ」シートで分かります。

## できあがり {#done}

8枚のシートのブックが、次のファイルからできています。

| ファイル | 書いてあるもの |
|---|---|
| `春の献立.yaml` | 値。料理、作り方、買う物、一週間の予定 |
| `今日の献立.xml` | 色と見た目の名前、シートごとの表 |
| `page-title.xml`、`page-sheet.xml`、`recipe-sheet.xml` | 何度も使う形 |

基礎⑤で覚えたのは、次の7つです。

| | 書き方 | 章 |
|---|---|---|
| 番号の付くくり返し | `{{#each recipe as step, i}}` と、`{{ i + 1 }}` | [4章](/courses/basics-5/04-rice) |
| シートのくり返し | `{{#each}}` の中の `<sheet>` | [5章](/courses/basics-5/05-sheets) |
| コンポーネント | `<component>` のファイルと、`<import src="…"/>` | [6章](/courses/basics-5/06-title) |
| 値を渡す | `<page-title text="買う物" columns="5"/>` | [7章](/courses/basics-5/07-pass)、[10章](/courses/basics-5/10-recipe-sheet) |
| 中身を渡す | `<slot/>` | [8章](/courses/basics-5/08-slot) |
| 渡す値を書いておく | `<param name="columns" type="number"/>` | [11章](/courses/basics-5/11-param)、[12章](/courses/basics-5/12-check) |
| ないときの値 | `<param … value="false"/>` | [12章](/courses/basics-5/12-check) |

忘れたら、この表から戻ってきてください。

## この先 {#next}

基礎は、これで終わりです。基礎①で1枚だった献立が、作り方まで入った8枚の献立帖になりました。

- 表からグラフを作るときは、[グラフのコース](/courses/chart/01-open)に進みます。
- 写真や予定を並べた冊子を作るときは、[見せ方のコース](/courses/layout/01-open)に進みます。
- タグや関数を名前で探すときは、[リファレンス](/reference)を使います。

どのコースも、基礎①から⑤までの書き方で作ります。

## 完成したコード {#full}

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
    <import src="components/page-sheet.xml"/>
    <import src="components/recipe-sheet.xml"/>
    <param name="title"/>
    <param name="start" type="date"/>
    <param name="end" type="date"/>
    <param name="meal" type="object">
      <param name="day"/>
      <param name="people" type="number"/>
      <param name="shop"/>
    </param>
    <param name="steps" type="array"/>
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
</book>
```

```xml
<!-- components/page-title.xml -->
<component>
  <head>
    <param name="text"/>
    <param name="columns" type="number"/>
  </head>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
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
