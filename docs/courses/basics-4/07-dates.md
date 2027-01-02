---
outline: 2
---

# 7. 一週間の日付を並べる

3枚目のシート「一週間の予定」を足して、日付の表を作ります。次の表が、この章の完成イメージです。この章で入れるのは、日付だけです。空いている「おかず」の列には、次の章で料理の名前を入れます。

```sheet 3
| 日付 | おかず |
| 4/5(月) | |
| 4/6(火) | |
| 4/7(水) | |
| 4/8(木) | |
| 4/9(金) | |
| 4/10(土) | |
| 4/11(日) | |
```

日付は、1日ずつ手で書きません。最初の日と最後の日だけを書いて、間の日付は excellent に並べてもらいます。

## 最初の日と最後の日を書く {#step1}

最初の日を `start`、最後の日を `end` という名前で、YAML に書きます。

```yaml
title: 今日の献立
start: 2027-04-05 # [!code ++]
end: 2027-04-11 # [!code ++]
meal:
```

日付は、`2027-04-05` のように、月と日を2けたで書きます。

## 一週間の予定のシートを足す {#step2}

「買う物」の `</sheet>` の下に、3つ目の `<sheet>` を足します。列の幅、印刷の設定、タイトルと、見出しだけの表です。

```xml
    </table>
  </sheet>
  <sheet name="一週間の予定"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="16"/> // [!code ++]
      <column address="B" width="30"/> // [!code ++]
      <print paper="a4" fit-width="1" center="horizontal"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">一週間の予定</cell> // [!code ++]
    <table address="A3" class="align-middle border"> // [!code ++]
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code ++]
        <th>日付</th><th>おかず</th> // [!code ++]
      </tr> // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

タイトル、表、見出しの `class` には、ほかのシートと同じものを書きました。これで、3枚のシートの見た目がそろいます。

## 一週間の日付を並べる {#step3}

最初の日と最後の日を、`dates(start, end)` と書いて渡すと、excellent が間の日付を並べた配列にします。この配列から、#eachブロックで日付を1つずつ取り出して、見出しの下に、日付の行を作ります。

```xml
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>日付</th><th>おかず</th>
  </tr>
  {{#each dates(start, end) as day}} // [!code ++]
  <tr class="h-24 text-center"> // [!code ++]
    <td type="date">{{ day }}</td> // [!code ++]
    <td></td> // [!code ++]
  </tr> // [!code ++]
  {{/each}} // [!code ++]
</table>
```

ブックを作ってみると、`2027/4/5` から `2027/4/11` までの日付が並びました。YAML に書いたのは2日分なのに、7日分の行ができています。

`dates(start, end)` のように、名前の後ろに `( )` が付いているものを、**関数**といいます。`( )` の中には、関数に使ってほしい値を書きます。これを、「値を渡す」といいます。関数は、渡された値を使って決まった仕事をし、結果を返します。

`dates` は、最初の日と最後の日を渡すと、その間の日付を並べた配列を返します。今回は、`2027-04-05` と `2027-04-11` を渡したので、次の配列が返ってきます。

```js
[
  '2027-04-05',
  '2027-04-06',
  '2027-04-07',
  '2027-04-08',
  '2027-04-09',
  '2027-04-10',
  '2027-04-11'
]
```

`day` には、この日付が1つずつ入ります。セルの `type="date"` は、「日付として入れる」という意味です。

## 曜日を表示する {#weekday}

このままでは、何曜日なのかが分かりません。「4/5(月)」のように、曜日まで出してみましょう。見せ方を変えるには、`format` を使います。

```xml
<td type="date">{{ day }}</td> // [!code --]
<td type="date" format="m/d([$-411]aaa)">{{ day }}</td> // [!code ++]
```

`m/d` が月と日、`[$-411]aaa` が日本語の曜日です。

ブックを作り直すと、4/5(月) から 4/11(日) までが並びます。おかずは、まだ空です。

## 遊んでみる {#play}

`end` を `2027-04-18` に変えると、二週間分になります。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[おかずを入れます](/courses/basics-4/08-plan)。

::: details ここまでのコード
```yaml
# 春の献立.yaml
template: 今日の献立.xml
title: 今日の献立
start: 2027-04-05
end: 2027-04-11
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
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <case formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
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
        <td type="date" format="m/d([$-411]aaa)">{{ day }}</td>
        <td></td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
