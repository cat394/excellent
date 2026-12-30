---
outline: 2
---

# 7. 色に名前を付ける

ここからは、後半です。3枚目のシート「一週間の予定」を作る前に、色と見た目を、どのシートでも短く書けるようにします。

この章では、表に使っている3つの色に名前を付けます。終わると、1か所を直すだけで、全部の表の色が変わるようになります。

## 同じ色が、何か所にもある {#same}

今の XML には、表が3つあります。どの表の見出しにも、同じ色を書いています。

```xml
<tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
```

緑を別の色に変えるには、3か所とも直すことになります。基礎②で、題名に名前を付けたときと同じです。

## 色に名前を付ける {#step1}

`class` に書く色には、`<var>` で名前を付けます。`<book>` のすぐ下の `<head>` に、次の3行を足します。

```xml
<head>
  <var name="--ink" value="#316745"/> // [!code ++]
  <var name="--main" value="#E2EEDA"/> // [!code ++]
  <var name="--line" value="#CFCCC2"/> // [!code ++]
  <rule name="done" type="list">
```

| 名前 | 使う所 |
|---|---|
| `--ink` | 見出しの文字 |
| `--main` | 見出しの背景 |
| `--line` | 表の線 |

名前は自分で決めます。`<var>` の名前は、`--` で始めます。

## 名前を使う {#step2}

色の番号を書いていた所を、名前に変えます。`[ ]` は残して、中だけを書き換えます。

「今日の献立」のシートにある、2つの表です。

```xml
<table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code --]
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
<table address="A3" class="align-middle border border-[--line]"> // [!code ++]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code ++]
    <th>絵</th><th>料理</th><th>時間</th>
```

```xml
<table address="A+2" class="align-middle border border-[#CFCCC2]"> // [!code --]
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
<table address="A+2" class="align-middle border border-[--line]"> // [!code ++]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code ++]
    <th>作る順番</th>
```

「買う物」のシートの表も、同じように変えます。

```xml
<table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code --]
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
<table address="A3" class="align-middle border border-[--line]"> // [!code ++]
  <tr class="text-center h-24 text-[--ink] bg-[--main]"> // [!code ++]
    <th>買う物</th><th>値段</th><th>数</th><th>金額</th><th>済み</th>
```

作ってみると、見た目は前と同じです。

## 遊んでみる {#play}

3つの色を、桜のような色に変えてみてください。

```xml
<var name="--ink" value="#9E3D3F"/>
<var name="--main" value="#F1E2E0"/>
<var name="--line" value="#DDD0CC"/>
```

3つの表の色が、一度に変わります。

気に入った色があれば、そのまま進んでかまいません。次は、[見た目に名前を付けます](/courses/basics-4/08-class)。

::: details ここまでのコード
```yaml
# 春の献立.yaml
template: 今日の献立.xml
title: 今日の献立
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
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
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
    <table address="A3" class="align-middle border border-[--line]">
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
    <table address="A+2" class="align-middle border border-[--line]">
      <tr class="text-center h-24 text-[--ink] bg-[--main]">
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
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">買う物</cell>
    <cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
    <table address="A3" class="align-middle border border-[--line]">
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
</book>
```
:::
