---
outline: 2
---

# 11. 自分の一週間に変える

一週間の予定表で、土曜と日曜の行に色を付けます。

| 日付 | おかず |
|---|---|
| 4/5(月) | 焼き鮭 |
| 4/6(火) | 菜の花のおひたし |
| 4/7(水) | だし巻き卵 |
| 4/8(木) |  |
| 4/9(金) | 菜の花のおひたし |
| <i class="added"></i>4/10(土) | 焼き鮭 |
| <i class="added"></i>4/11(日) |  |

これで、基礎④のブックは完成です。そのあと、YAML をもう1つ作って、自分の家の一週間の献立を作ります。

## 土曜と日曜に色を付ける {#step1}

使うのは、[基礎③の9章](/courses/basics-3/09-done)で買った物に線を引いた、`<condition>` です。今度は、「日付が土曜か日曜のとき、背景に色を付ける」と書きます。

ブック全体の `<head>` に、`<condition>` をもう1つ足します。

```xml
</rule>
<condition name="done">
  <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
</condition>
<condition name="weekend"> // [!code ++]
  <highlight formula-r1c1="=WEEKDAY(RC1,2)>5" class="bg-[--main]"/> // [!code ++]
</condition> // [!code ++]
```

式を、内側から順に読みます。

| 書いたもの | 意味 |
|---|---|
| `RC1` | 同じ行の、1列目。日付のセル |
| `WEEKDAY(RC1,2)` | 日付の曜日を、月曜の1から日曜の7までの番号にする、Excel の関数 |
| `>5` | 5より大きいとき。土曜の6と、日曜の7 |

`class` には、7章で名前を付けた `--main` の色を使いました。

次に、この `weekend` を、日付とおかずの2つのセルで使います。

```xml
  {{#each dates(start, end) as day}}
  <tr class="h-24 text-center">
    <td type="date" format="m/d([$-411]aaa)">{{ day }}</td> // [!code --]
    <td>{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td> // [!code --]
    <td type="date" format="m/d([$-411]aaa)" condition="weekend">{{ day }}</td> // [!code ++]
    <td condition="weekend">{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td> // [!code ++]
  </tr>
  {{/each}}
</table>
```

作ってみると、4/10(土) と 4/11(日) の行に、色が付きます。

## 自分の一週間を作る {#mine}

`春の献立.yaml` を同じフォルダーにコピーして、名前を `今週の献立.yaml` に変えます。書き換えるのは、コピーしたほうです。

- `start` と `end` を、今週の日付にする。
- `plan` を、自分の家のおかずにする。日付も今週に合わせる。
- `meal`、`dishes`、`steps`、`items` を、今日の分にする。

たとえば、5/10 から始まる週なら、始まりは次のようになります。

```yaml
# 今週の献立.yaml
template: 今日の献立.xml
title: わが家の献立
start: 2027-05-10
end: 2027-05-16
```

`template` は、変えません。「ブックを作る」で `今週の献立.yaml` を選ぶと、`今週の献立.xlsx` ができます。「一週間の予定」には、5/10(月) から 5/16(日) までが並び、5/15(土) と 5/16(日) に色が付いています。

```text
練習4
├─ 春の献立.yaml  → 春の献立.xlsx
├─ 今週の献立.yaml → 今週の献立.xlsx
├─ 今日の献立.xml   ← どちらも、これを使う
└─ images
```

**1つの XML から、2つのブックができました。** 来週の分も、YAML をコピーして値を変えるだけです。

## できあがり {#done}

基礎④で覚えたのは、次の5つです。

| | 書き方 | 章 |
|---|---|---|
| YAML | `title: 今日の献立`、`- ごはんを炊く` | [3章](/courses/basics-4/03-title)、[4章](/courses/basics-4/04-object)、[5章](/courses/basics-4/05-array)、[6章](/courses/basics-4/06-items) |
| 色の名前 | `<var name="--main" …>` と、`bg-[--main]` | [7章](/courses/basics-4/07-var) |
| 見た目の名前 | `<class name="t-head" …>` と、`class="t-head"` | [8章](/courses/basics-4/08-class) |
| 日付を並べる関数 | `dates(start, end)` | [9章](/courses/basics-4/09-dates) |
| くり返しの中のくり返し | `{{#each}}` の中の `{{#each}}` | [10章](/courses/basics-4/10-plan) |

忘れたら、この表から戻ってきてください。

## この先 {#next}

ここまで読むと、[グラフ](/courses/chart/01-open)と[見せ方](/courses/layout/01-open)のコースも始められます。

基礎のコースは、ここまでです。[応用①](/courses/applied-1/01-open)では、このブックに、料理の作り方のシートを足します。基礎で使った `{{#each}}` を使って、シートを料理の数だけ増やします。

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
