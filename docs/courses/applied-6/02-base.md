---
outline: 2
---

# 2. 応用⑤のブックを用意する

これから色を変えていく、応用⑤のブックを用意します。一緒に、色と見た目の名前の付け方をおさらいします。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`応用⑥の練習` という名前のフォルダーを作ります。このコースで作るファイルは、全部ここに入れます。

   準備が終わると、フォルダーの中は次のようになります。

   ```text
   応用⑥の練習
   ├─ 今日の献立.xml
   ├─ images
   │  ├─ gohan.png
   │  ├─ misoshiru.png
   │  ├─ yakizake.png
   │  ├─ nanohana.png
   │  ├─ dashimaki.png
   │  └─ no-picture.png
   ├─ components
   │  ├─ mark.png
   │  ├─ page-title.xml
   │  ├─ page-sheet.xml
   │  └─ recipe-sheet.xml
   └─ 献立
      └─ 春の献立.yaml
   ```

2. 1章で使った `applied-6` フォルダーから、`images` フォルダーを `応用⑥の練習` フォルダーにコピーします。

3. メモ帳に次のコードを貼り付けて、`応用⑥の練習` フォルダーに `今日の献立.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

```xml
<!-- 今日の献立.xml -->
<book>
  {{import 'components/page-sheet.xml'}}
  {{import 'components/recipe-sheet.xml'}}
  {{param title: string}}
  {{param start: date}}
  {{param end: date}}
  {{param steps: string[]}}
  {{param memos: string[]}}
  {{param meal: {
    day: string,
    people: number,
    shop: string,
  }}}
  {{param plan: {
    date: date,
    dish: string,
  }[]}}
  {{param dishes: {
    picture: path = 'images/no-picture.png',
    name: string,
    minutes: number,
    recipe: string[],
  }[]}}
  {{param items: {
    name: string,
    price: number,
    amount: number,
    season: boolean = false,
  }[]}}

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
  <recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}" picture="{{ dish.picture }}"/>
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

4. `応用⑥の練習` フォルダーの中に、`献立` という名前のフォルダーを作ります。次のコードを、その中に `春の献立.yaml` という名前で保存します。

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
```

5. `応用⑥の練習` フォルダーの中に、`components` という名前のフォルダーを作ります。1章で使った `applied-6` フォルダーの、`components` フォルダーから、`mark.png` をその中にコピーします。

6. 次の3つのコードを、`components` フォルダーに保存します。

`page-title.xml` という名前で保存するコードです。

```xml
<!-- components/page-title.xml -->
<component>
  {{param text: string}}
  {{param columns: number}}

  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]"><img src="mark.png" height="1.2"/>{{ text }}</cell>
</component>
```

`page-sheet.xml` という名前で保存するコードです。

```xml
<!-- components/page-sheet.xml -->
<component>
  {{import 'page-title.xml'}}
  {{param title: string}}
  {{param columns: number}}

  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
    <slot/>
  </sheet>
</component>
```

`recipe-sheet.xml` という名前で保存するコードです。

```xml
<!-- components/recipe-sheet.xml -->
<component>
  {{import 'page-sheet.xml'}}
  {{param name: string}}
  {{param minutes: number}}
  {{param recipe: string[]}}
  {{param picture: path}}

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
    <cell address="A+2" colspan="2"><img src="{{ picture }}" height="6"/></cell>
  </page-sheet>
</component>
```

7. `excellent.xlsm` の「ブックを作る」を押し、`献立` フォルダーの **`春の献立.yaml`** を選びます。

10枚のシートができました。

## 前回のおさらい {#remember}

| 書いたもの | 意味 | 参照 |
|---|---|---|
| `<var name="--main" value="#E2EEDA"/>` | 色に名前を付ける | [基礎④の7章](/courses/basics-4/07-var) |
| `bg-[--main]` | 名前を付けた色を、背景に使う | [基礎④の7章](/courses/basics-4/07-var) |
| `<class name="t-head" value="…"/>` | 見た目に名前を付ける | [基礎④の8章](/courses/basics-4/08-class) |
| `<rule name="done" type="list">` と `<option>` | セルで選べる値に名前を付ける | [基礎③の8章](/courses/basics-3/08-rule) |

絵の場所の書き方は、[応用⑤のまとめ](/courses/applied-5/07-default#done)に表があります。

## 今ある色と見た目の名前を見る {#names}

`今日の献立.xml` の `<head>` では、次の名前を付けています。

| 名前 | 付けたもの |
|---|---|
| `--ink` | 緑。タイトルと、表の見出しの文字の色 |
| `--main` | うすい緑。表の見出しの背景の色 |
| `--line` | 灰色。表の線の色 |
| `t-title` | タイトルの見た目 |
| `t-table` | 表の見た目 |
| `t-head` | 表の見出しの見た目 |
| `done`（`<rule>`） | 「済」を選べるセル |
| `done`、`weekend`（`<condition>`） | 値によって変わる見た目 |

次は、[色がどこまで変わるかを見ます](/courses/applied-6/03-reach)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{import 'components/page-sheet.xml'}}
  {{import 'components/recipe-sheet.xml'}}
  {{param title: string}}
  {{param start: date}}
  {{param end: date}}
  {{param steps: string[]}}
  {{param memos: string[]}}
  {{param meal: {
    day: string,
    people: number,
    shop: string,
  }}}
  {{param plan: {
    date: date,
    dish: string,
  }[]}}
  {{param dishes: {
    picture: path = 'images/no-picture.png',
    name: string,
    minutes: number,
    recipe: string[],
  }[]}}
  {{param items: {
    name: string,
    price: number,
    amount: number,
    season: boolean = false,
  }[]}}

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
  <recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}" picture="{{ dish.picture }}"/>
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
```

```xml
<!-- components/page-title.xml -->
<component>
  {{param text: string}}
  {{param columns: number}}

  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]"><img src="mark.png" height="1.2"/>{{ text }}</cell>
</component>
```

```xml
<!-- components/page-sheet.xml -->
<component>
  {{import 'page-title.xml'}}
  {{param title: string}}
  {{param columns: number}}

  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
    <slot/>
  </sheet>
</component>
```

```xml
<!-- components/recipe-sheet.xml -->
<component>
  {{import 'page-sheet.xml'}}
  {{param name: string}}
  {{param minutes: number}}
  {{param recipe: string[]}}
  {{param picture: path}}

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
    <cell address="A+2" colspan="2"><img src="{{ picture }}" height="6"/></cell>
  </page-sheet>
</component>
```
:::
