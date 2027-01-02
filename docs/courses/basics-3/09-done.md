---
outline: 2
---

# 9. 買った物に線を引く

「済」を選んだら、その行に線が引かれるようにします。残りの買う物が、ひと目で分かります。

```sheet 3
| 買う物 | 値段 | 数 | 金額 | 済み |
| ~~豆腐~~ | ~~90円~~ | ~~2~~ | ~~180円~~ | ~~済~~ |
| 鮭（1切れ） | 220円 | 3 | 660円 | |
```

はじめに「いつ、どんな見た目にするか」を決めて、次に、それを行のセルで使います。

## いつ、どう変えるかを決める {#step1}

使うのは、Excel の「条件付き書式」と同じ `<condition>` です。`<rule>` の下に書きます。中の `<highlight>` に、いつ変えるかの式と、そのときの見た目の `class` を書きます。

```xml
<head>
  <rule name="done" type="list">
    <option>済</option>
  </rule>
  <condition name="done"> // [!code ++]
    <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/> // [!code ++]
  </condition> // [!code ++]
</head>
```

| 書いたもの | 意味 |
|---|---|
| `formula-r1c1='=RC5="済"'` | いつ変えるか。同じ行の5列目が「済」のとき |
| `class="line-through …"` | どんな見た目にするか。線を引いて、文字を灰色にする |

`RC5` は、「同じ行の、5列目」です。合計の式の `R4` と同じで、`[ ]` のない数は、シートの行や列の番号そのものです。5列目は E 列、つまり「済み」の列です。

`RC[-1]` のように書くと、名前のセルと値段のセルで、違う列を見てしまいます。どのセルからも「済み」の列を見たいので、`[ ]` を付けません。

## 行のセルに使う {#step2}

使い方は、`rule` と同じです。買う物の行の5つのセル全部に、`condition="done"` と書きます。

```xml
{{#each items as item}}
<tr class="h-24">
  <td>{{ item.name }}{{#if item.season}}（旬）{{/if}}</td> // [!code --]
  <td format='#,##0"円"'>{{ item.price }}</td> // [!code --]
  <td class="text-center">{{ item.amount }}</td> // [!code --]
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td> // [!code --]
  <td class="text-center" rule="done"></td> // [!code --]
  <td condition="done">{{ item.name }}{{#if item.season}}（旬）{{/if}}</td> // [!code ++]
  <td format='#,##0"円"' condition="done">{{ item.price }}</td> // [!code ++]
  <td class="text-center" condition="done">{{ item.amount }}</td> // [!code ++]
  <td type="formula-r1c1" format='#,##0"円"' condition="done">=RC[-2]*RC[-1]</td> // [!code ++]
  <td class="text-center" rule="done" condition="done"></td> // [!code ++]
</tr>
{{/each}}
```

「済み」のセルには、`rule` と `condition` の両方を書きました。どちらも `done` という名前ですが、`rule` は `<rule>` から、`condition` は `<condition>` から探すので、混ざりません。

作ってみて、豆腐の「済み」で `済` を選んでください。豆腐の行に、線が引かれます。Delete キーで「済」を消すと、線も消えます。

## #ifブロックとの違い {#difference}

条件で変えるものが、2つになりました。

| | いつ決まるか | 使った所 |
|---|---|---|
| #ifブロック | ブックを作るとき | 旬の物に「（旬）」を付ける |
| `<condition>` | Excel で値を変えるたび | 買った物に線を引く |

旬かどうかは、作るときに決まっています。買ったかどうかは、店に行くまで分かりません。だから、#ifブロックと `<condition>` を使い分けています。

## 遊んでみる {#play}

`<highlight>` の `class` を、`bg-[#EDEDEB]` に変えてみましょう。線の代わりに、行の背景が灰色になります。

試し終わったら、上のコードに戻しておきます。次は、[買う物を足して、印刷できるようにします](/courses/basics-3/10-print)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3, shop: '駅前のスーパー'} }}
  {{const dishes = [
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
    {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10},
    {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15}
  ]}}
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}}
  {{const items = [
    {name: '豆腐', price: 90, amount: 2},
    {name: '鮭（1切れ）', price: 220, amount: 3},
    {name: '菜の花', price: 180, amount: 1, season: true},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1}
  ]}}
  <head>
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
    <table address="A3" class="align-middle border border-[#CFCCC2]">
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
    <table address="A+2" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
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
    </head>
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">買う物</cell>
    <cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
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
</book>
```
:::
