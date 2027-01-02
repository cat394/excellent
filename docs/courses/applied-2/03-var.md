---
outline: 2
---

# 3. 色に名前を付ける

5つの表の見出しに使っている、2つの色に名前を付けます。1か所を直すだけで、全部の表の色が変わるようになります。

## 同じ色を使っている所を見る {#same}

今の XML には、表が5つあります。どの表の見出しにも、同じ色を書いています。

```xml
<tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
```

このままでは、緑を別の色に変えるときに、5か所とも直すことになってしまいます。シートを足せば、直す所はさらに増えます。

そこで、[基礎②の3章](/courses/basics-2/03-const)でタイトルの文字に名前を付けたように、色にも名前を付けます。

## 色に名前を付ける {#step1}

`class` に書く色には、`<var>` で名前を付けます。`<book>` のすぐ下の `<head>` に、次の2行を足します。

```xml
<head>
  <var name="--ink" value="#316745"/> // [!code ++]
  <var name="--main" value="#E2EEDA"/> // [!code ++]
  <rule name="done" type="list">
```

| 名前 | 使う所 |
|---|---|
| `--ink` | 見出しの文字 |
| `--main` | 見出しの背景 |

名前は自分で決めます。`<var>` の名前は、`--` で始めます。

## 付けた名前を使う {#step2}

色の番号を書いていた所を、名前に変えます。`[ ]` は残して、中だけを書き換えます。

「今日の献立」のシートにある、2つの表です。

```xml
<table address="A3" class="align-middle border">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code ++]
    <th>絵</th><th>料理</th><th>時間</th>
```

```xml
<table address="A+2" class="align-middle border">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code ++]
    <th>料理を作る順番</th>
```

「買う物」のシートの表も、同じように変えます。

```xml
<table address="A3" class="align-middle border">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code ++]
    <th>買う物</th><th>値段</th><th>数</th><th>金額</th><th>済み</th>
```

「一週間の予定」のシートの表です。

```xml
<table address="A3" class="align-middle border">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code ++]
    <th>日付</th><th>おかず</th>
```

「料理の作り方」のシートの表です。

```xml
<table address="A3" class="align-middle border">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code ++]
    <th>順番</th><th>作り方</th>
```

これで、見出しの色を変えるときは、`<head>` に書いた `<var>` の値を直すだけになりました。表がいくつに増えても、直す所は増えません。

## 遊んでみる {#play}

2つの色を、桜のような色に変えてみましょう。

```xml
<var name="--ink" value="#9E3D3F"/>
<var name="--main" value="#F1E2E0"/>
```

8枚のシートの表の色が、一度に変わります。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[見た目に名前を付けます](/courses/applied-2/04-class)。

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
      <tr class="text-center h-24 text-[--ink] bg-[--main]">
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
      <tr class="text-center h-24 text-[--ink] bg-[--main]">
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
      <tr class="text-center h-24 text-[--ink] bg-[--main]">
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
      <tr class="text-center h-24 text-[--ink] bg-[--main]">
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
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ dish.name }}</cell>
    <cell address="A2" colspan="2" class="text-center">かかる時間 {{ dish.minutes }}分</cell>
    <table address="A3" class="align-middle border">
      <tr class="text-center h-24 text-[--ink] bg-[--main]">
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
