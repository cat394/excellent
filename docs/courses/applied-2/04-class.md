---
outline: 2
---

# 4. 見た目に名前を付ける

タイトル、表、見出しの長い `class` を、`t-title`、`t-table`、`t-head` という短い名前で書けるようにします。

今の見出しの `class` は、色に名前が付いても、まだ長いままです。

```xml
<tr class="text-center h-24 text-[--ink] bg-[--main]">
```

このままでは、シートを足すたびに、この組み合わせを写すことになってしまいます。そこで、組み合わせにも名前を付けます。

## クラスの組み合わせに名前を付ける {#step1}

クラスの組み合わせには、`<class>` で名前を付けます。`<var>` の下に、次の3行を足します。

```xml
<var name="--ink" value="#316745"/>
<var name="--main" value="#E2EEDA"/>
<class name="t-title" value="text-16 text-center align-middle h-45"/> // [!code ++]
<class name="t-table" value="align-middle border"/> // [!code ++]
<class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]"/> // [!code ++]
<rule name="done" type="list">
```

| 名前 | 使う所 |
|---|---|
| `t-title` | シートのタイトル |
| `t-table` | 表 |
| `t-head` | 表の見出しの行 |

名前は自分で決めます。`text-center` のような、もとからあるクラスと見分けられるように、`t-` で始めました。

`<class>` の中でも、`<var>` の名前を使えます。

## 付けた名前を使う {#step2}

長い組み合わせを書いていた所を、名前に変えます。まず、「今日の献立」のシートです。

```xml
<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code --]
<cell address="A1" colspan="3" class="t-title">{{ title }}</cell> // [!code ++]
<cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell>
<table address="A3" class="align-middle border"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code --]
<table address="A3" class="t-table"> // [!code ++]
  <tr class="t-head"> // [!code ++]
    <th>絵</th><th>料理</th><th>時間</th>
```

```xml
<table address="A+2" class="align-middle border"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code --]
<table address="A+2" class="t-table"> // [!code ++]
  <tr class="t-head"> // [!code ++]
    <th>料理を作る順番</th>
```

「買う物」のシートも、同じように変えます。

```xml
<cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">買う物</cell> // [!code --]
<cell address="A1" colspan="5" class="t-title">買う物</cell> // [!code ++]
<cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
<table address="A3" class="align-middle border"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code --]
<table address="A3" class="t-table"> // [!code ++]
  <tr class="t-head"> // [!code ++]
    <th>買う物</th><th>値段</th><th>数</th><th>金額</th><th>済み</th>
```

「一週間の予定」のシートです。

```xml
<cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">一週間の予定</cell> // [!code --]
<table address="A3" class="align-middle border"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code --]
<cell address="A1" colspan="2" class="t-title">一週間の予定</cell> // [!code ++]
<table address="A3" class="t-table"> // [!code ++]
  <tr class="t-head"> // [!code ++]
    <th>日付</th><th>おかず</th>
```

「料理の作り方」のシートです。

```xml
<cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ dish.name }}</cell> // [!code --]
<cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell> // [!code ++]
<cell address="A2" colspan="2" class="text-center">かかる時間 {{ dish.minutes }}分</cell>
<table address="A3" class="align-middle border"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code --]
<table address="A3" class="t-table"> // [!code ++]
  <tr class="t-head"> // [!code ++]
    <th>順番</th><th>作り方</th>
```

これで、シートを足すときは、長い組み合わせを写さなくても、短い名前を書くだけで、ほかのシートと同じ見た目になります。

## 遊んでみる {#play}

`t-head` の `h-24` を `h-30` に変えてみましょう。8枚のシートの表の見出しが、全部高くなります。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[タイトルを別の XML ファイルに移します](/courses/applied-2/05-file)。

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
  <head>
    <var name="--ink" value="#316745"/>
    <var name="--main" value="#E2EEDA"/>
    <class name="t-title" value="text-16 text-center align-middle h-45"/>
    <class name="t-table" value="align-middle border"/>
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]"/>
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
  {{#each dishes as dish}}
  <sheet name="{{ dish.name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell>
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
:::
