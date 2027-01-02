---
outline: 2
---

# 行に番号を付ける

基礎④の献立のブックで、「料理を作る順番」の表に番号の列を足します。次の表が、完成イメージです。番号は YAML に書かずに、excellent に付けてもらいます。

```sheet 11
| 番号 | 料理を作る順番 |
| 1 | ごはんを炊く |
| 2 | 味噌汁を作る |
| 3 | 鮭を焼く |
| 4 | 菜の花をゆでる |
| 5 | 卵を焼く |
```

## 練習用のファイルを準備する {#ready}

1. ダウンロードした ZIP の `examples` フォルダーから、`basics-4` フォルダーをデスクトップなどにコピーして、名前を `番号の練習` に変えます。[基礎④](/courses/basics-4/01-open)で完成したブックのファイルです。

   ```text
   番号の練習
   ├─ 春の献立.yaml   ← 「ブックを作る」で選ぶ
   ├─ 今日の献立.xml  ← この中を書き換える
   └─ images
   ```

2. `excellent.xlsm` の「ブックを作る」を押し、`番号の練習` フォルダーの **`春の献立.yaml`** を選びます。

「今日の献立」「買う物」「一週間の予定」の、3枚のシートができました。

## くり返しの番号を取り出す {#index}

「料理を作る順番」の行は、`steps` の値を #eachブロックで1つずつ取り出して作っています。#eachブロックは、値と一緒に、その値の番号も取り出せます。`as step` の後ろに、`,` と、番号に付ける名前を書きます。ここでは、`i` という名前にします。

見出しに「番号」を足して、取り出した番号をその列に書いてみましょう。

```xml
    <th>料理を作る順番</th> // [!code --]
    <th>番号</th><th>料理を作る順番</th> // [!code ++]
  </tr>
  {{#each steps as step}} // [!code --]
  {{#each steps as step, i}} // [!code ++]
  <tr class="h-24">
    <td class="text-center">{{ i }}</td> // [!code ++]
    <td>{{ step }}</td>
  </tr>
  {{/each}}
```

ブックを作ってみると、番号が入りました。ただし、1 からではなく、0 から 4 までの番号です。`dishes[0]` と書いて1つ目の料理を取り出したときと同じで、配列の番号は 0 から始まるからです。

## 番号を 1 から始める {#plus}

そこで、`i` に 1 を足します。`{{ }}` の中には、計算の式も書けます。

```xml
<td class="text-center">{{ i }}</td> // [!code --]
<td class="text-center">{{ i + 1 }}</td> // [!code ++]
```

| | `i` | `{{ i + 1 }}` | `{{ step }}` |
|---|---|---|---|
| 1回目 | 0 | 1 | ごはんを炊く |
| 2回目 | 1 | 2 | 味噌汁を作る |
| 3回目 | 2 | 3 | 鮭を焼く |
| 4回目 | 3 | 4 | 菜の花をゆでる |
| 5回目 | 4 | 5 | 卵を焼く |

ブックを作ってみると、1 から 5 までの番号が入ります。

## 遊んでみる {#play}

`春の献立.yaml` の `steps` の途中に、1行足してみましょう。

```yaml
steps:
  - ごはんを炊く
  - 味噌汁を作る
  - お茶をいれる # [!code ++]
  - 鮭を焼く
  - 菜の花をゆでる
  - 卵を焼く
```

表の行が6つになり、番号も 1 から 6 までになります。足した行より下の番号を、自分で直す必要はありません。

試し終わったら、下の「[完成したコード](#full)」に戻しておきます。

詳しい書き方は、[#eachブロックの番号](/template/each#number)を参照してください。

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
        <th>番号</th><th>料理を作る順番</th>
      </tr>
      {{#each steps as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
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
</book>
```
