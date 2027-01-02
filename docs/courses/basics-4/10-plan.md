---
outline: 2
---

# 10. 日ごとのおかずを入れる

前の章で作った一週間の予定表の、それぞれの日に、おかずを入れていきます。次の表が、この章の完成イメージです。前の章で空けておいた「おかず」の列に、料理の名前が入ります。おかずを決めていない 4/8 と 4/11 は、空のままです。

```sheet 3
| 日付 | おかず |
| 4/5(月) | 焼き鮭 |
| 4/6(火) | 菜の花のおひたし |
| 4/7(水) | だし巻き卵 |
| 4/8(木) |  |
| 4/9(金) | 菜の花のおひたし |
| 4/10(土) | 焼き鮭 |
| 4/11(日) |  |
```

おかずは、「4/5 は焼き鮭」のように、日付と組にして YAML に書きます。表のほうでは、行の日付と同じ日付のおかずを、YAML から探して入れます。

そのためにすることは、次の2つです。

1. YAML に、日付とおかずを書く
2. 空のセルに、日付の合うおかずを書く

## 日付とおかずを YAML に書く {#step1}

ごはんと味噌汁は毎日作ることにして、おかずだけを決めます。YAML に `plan` を足して、日付とおかずを並べます。`dishes` や `items` と同じ、オブジェクトの配列です。

```yaml
end: 2027-04-11
plan: # [!code ++]
  - date: 2027-04-05 # [!code ++]
    dish: 焼き鮭 # [!code ++]
  - date: 2027-04-06 # [!code ++]
    dish: 菜の花のおひたし # [!code ++]
  - date: 2027-04-07 # [!code ++]
    dish: だし巻き卵 # [!code ++]
  - date: 2027-04-09 # [!code ++]
    dish: 菜の花のおひたし # [!code ++]
  - date: 2027-04-10 # [!code ++]
    dish: 焼き鮭 # [!code ++]
meal:
```

4/8 と 4/11 のおかずは、書いていません。おかずが決まっていない日や、おかずを作らない日は、`plan` に書かなくてよいことにします。

## 日付の合うおかずを表に入れる {#step2}

次は、表です。4/5 の行には `plan` の中の 4/5 のおかず、4/6 の行には 4/6 のおかずを入れます。

`plan` を上から1つずつ見て、日付がこの行と同じなら、そのおかずを書きます。使うのは、#eachブロックと #ifブロックです。「一週間の予定」シートの、空のセルを変えます。

```xml
  {{#each dates(start, end) as day}}
  <tr class="h-24 text-center">
    <td type="date" format="m/d([$-411]aaa)">{{ day }}</td>
    <td></td> // [!code --]
    <td>{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td> // [!code ++]
  </tr>
  {{/each}}
</table>
```

`<td>` の中が長いので、改行して見てみます。

```text
{{#each plan as p}}
  {{#if p.date == day}}
    {{ p.dish }}
  {{/if}}
{{/each}}
```

外側から順に読みます。

1. `{{#each plan as p}}`：`plan` を、上から1つずつ見る
2. `{{#if p.date == day}}`：日付が、この行の日付と同じなら
3. `{{ p.dish }}`：おかずをセルに書く

`==` は、「左と右が同じなら」という意味です。`day` には、外側のくり返しから、この行の日付が入っています。くり返しの中に、もう1つくり返しを書くと、このように両方の値を使えます。

## おかずが入る流れを見る {#rounds}

| 行の日付（`day`） | `plan` にある、日付が同じもの | できるセル |
|---|---|---|
| `2027-04-05` | 焼き鮭 | `<td>焼き鮭</td>` |
| `2027-04-06` | 菜の花のおひたし | `<td>菜の花のおひたし</td>` |
| `2027-04-07` | だし巻き卵 | `<td>だし巻き卵</td>` |
| `2027-04-08` | なし | `<td></td>` |
| `2027-04-09` | 菜の花のおひたし | `<td>菜の花のおひたし</td>` |
| `2027-04-10` | 焼き鮭 | `<td>焼き鮭</td>` |
| `2027-04-11` | なし | `<td></td>` |

作ってみると、4/5(月) に焼き鮭、4/6(火) に菜の花のおひたしが入ります。4/8(木) と 4/11(日) のおかずは、`plan` に書いていないので、空のままです。

## 遊んでみる {#play}

`plan` に、4/11 のおかずを足してみましょう。

```yaml
  - date: 2027-04-10
    dish: 焼き鮭
  - date: 2027-04-11 # [!code ++]
    dish: だし巻き卵 # [!code ++]
```

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[土曜と日曜に色を付けます](/courses/basics-4/11-weekend)。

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
        <td type="date" format="m/d([$-411]aaa)">{{ day }}</td>
        <td>{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
