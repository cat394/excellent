---
outline: 2
---

# 3. 作り方のシートに渡す値を書く

`<recipe-sheet>` がどんな値を受け取るかを、`recipe-sheet.xml` の先頭に書きます。

今の `recipe-sheet.xml` には、受け取る値をまとめて書いた所がありません。しばらくしてから使おうとすると、何を渡せばよいかを知るために、ファイルの中の `{{ }}` を全部探すことになってしまいます。

そこで、ファイルの先頭に、コンポーネントがどんな値を受け取ろうとしているかを書いておきます。後で見返したときに、はっきり分かりますし、間違った値を渡してしまったときは、「ログ」シートで気づけるようになります。

## 渡している値を思い出す {#list}

`今日の献立.xml` では、`<recipe-sheet>` に、次の3つの値を渡していました。

```xml
<!-- 今日の献立.xml -->
<recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}"/>
```

`recipe-sheet.xml` では、渡された値を、次の所で使っています。

```xml
<!-- components/recipe-sheet.xml -->
<page-sheet title="{{ name }}" columns="2">
  <!-- … -->
  <cell address="A2" colspan="2" class="text-center">かかる時間 {{ minutes }}分</cell>
  <!-- … -->
  {{#each recipe as step, i}}
  <tr class="h-24">
    <td class="text-center">{{ i + 1 }}</td>
    <td>{{ step }}</td>
  </tr>
  {{/each}}
  <!-- … -->
</page-sheet>
```

受け取る値を表にすると、次のようになります。

| 受け取る値 | 種類 | 使う所 |
|---|---|---|
| `name` | 文字 | シートの名前と題名 |
| `minutes` | 数 | A2 の「かかる時間」 |
| `recipe` | 文字を並べた配列 | 表の行。1つずつ取り出して使う |

## 受け取る値を先頭に書く {#step1}

この表の内容を、`recipe-sheet.xml` の先頭に書いていきます。場所は、import宣言の下です。

```xml
<component>
  {{import 'page-sheet.xml'}}
  {{param name: string}} // [!code ++]
  {{param minutes: number}} // [!code ++]
  {{param recipe: string[]}} // [!code ++]

  <page-sheet title="{{ name }}" columns="2">
```

はじめの `{{param name: string}}` を、左から順に見ていきます。

| 書いたもの | 意味 |
|---|---|
| `param` | 「この値を受け取ります」と、excellent に伝える言葉 |
| `name` | 受け取る値の名前 |
| `:` | 左の名前と、右の種類を区切る |
| `string` | 値の種類。文字 |

これも、これから使う名前を excellent に伝えておく書き方なので、const宣言や import宣言と同じ宣言です。`param` で始まるので、**param宣言**といいます。

ほかの2つも、同じ形の param宣言です。3つの意味は、次のとおりです。

| 書いたもの | 意味 |
|---|---|
| `{{param name: string}}` | `name` という名前で、文字を受け取る |
| `{{param minutes: number}}` | `minutes` という名前で、数を受け取る |
| `{{param recipe: string[]}}` | `recipe` という名前で、文字を並べた配列を受け取る。後ろの `[]` が、配列の印 |

ほかの種類は、[param宣言](/template/param#type)のページにあります。

## 渡し忘れてみる {#play}

`今日の献立.xml` の `<recipe-sheet>` から、`recipe` を消して作ってみてください。

```xml
<recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}"/> // [!code --]
<recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}"/> // [!code ++]
```

作り方のシートの表は、見出しだけになります。作り方のシートは5枚あるので、「ログ」シートには、次の2つの文が5回ずつ残ります。

- `<recipe-sheet>の「recipe」が渡されていません。`
- `「recipe」の値がないため、{{#each}}の中は出力しません。`

上の文は、param宣言を書いたので残った文です。`<recipe-sheet>` に `recipe` を渡し忘れたことが、はっきり分かります。下の文は、そのせいで表の行を作れなかった、という知らせです。

試し終わったら、元に戻しておきます。次は、[題名とシートの形に渡す値を書きます](/courses/applied-4/04-others)。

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
memos:
  - 味噌汁の豆腐は、小さめに切る
  - 鮭にふる塩は、少なめにする
  - 菜の花は、多めに買う
```

```xml
<!-- 今日の献立.xml -->
<book>
  {{import 'components/page-sheet.xml'}}
  {{import 'components/recipe-sheet.xml'}}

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
  {{import 'page-sheet.xml'}}
  {{param name: string}}
  {{param minutes: number}}
  {{param recipe: string[]}}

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
  {{import 'page-title.xml'}}

  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
    <slot/>
  </sheet>
</component>
```

```xml
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]">{{ text }}</cell>
</component>
```
:::
