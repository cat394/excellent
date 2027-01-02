---
outline: 2
---

# 8. 「済」を選べるようにする

右端に、「済み」の列を作り、セルで「済」を選べるようにします。

## 「済み」の列を足す {#column}

まず、空のセルが並んだ列を足します。

```xml
  <column address="A" width="24"/>
  <column address="B:D" width="12"/> // [!code --]
  <column address="B:E" width="12"/> // [!code ++]
</head>
<cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">買う物</cell> // [!code --]
<cell address="A2" colspan="4" class="text-center">{{ meal.day }} {{ meal.shop }}</cell> // [!code --]
<cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">買う物</cell> // [!code ++]
<cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell> // [!code ++]
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>買う物</th><th>値段</th><th>数</th><th>金額</th> // [!code --]
    <th>買う物</th><th>値段</th><th>数</th><th>金額</th><th>済み</th> // [!code ++]
  </tr>
  {{#each items as item}}
  <tr class="h-24">
    <td>{{ item.name }}{{#if item.season}}（旬）{{/if}}</td>
    <td format='#,##0"円"'>{{ item.price }}</td>
    <td class="text-center">{{ item.amount }}</td>
    <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
    <td class="text-center"></td> // [!code ++]
  </tr>
  {{/each}}
  <tr class="h-28 font-bold">
    <td></td>
    <td></td>
    <td class="text-center">合計</td>
    <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
    <td></td> // [!code ++]
  </tr>
</table>
```

列がまた1つ増えたので、`colspan` を5に変えました。合計の行にも、空のセルを1つ足しています。

作ってみて、豆腐の「済み」のセルに、「済」と打ってみましょう。

これでも印は付けられますが、同じセルに「済み」や「OK」とも打ててしまいます。次の章で、「済」と書いた行に線を引くので、書き方がばらばらだと、線の引かれない行が出てきます。

## 選べる値を「済」だけに決める {#step1}

そこで、セルに入れてよい値の決まりを、`<rule>` で作ります。Excel の「データの入力規則」と同じものです。選べる値は、`<option>` で書きます。

`<book>` のすぐ下の変数の下に、`<head>` を足します。

```xml
  {name: 'ねぎ', price: 120, amount: 1}
]}}
<head> // [!code ++]
  <rule name="done" type="list"> // [!code ++]
    <option>済</option> // [!code ++]
  </rule> // [!code ++]
</head> // [!code ++]
<sheet name="{{ title }}">
```

| 書いたもの | 意味 |
|---|---|
| `<head>` | ブック全体の設定を書く所 |
| `name="done"` | 決まりの名前。自分で決める |
| `type="list"` | 並べた中から選ぶ、という決まり |
| `<option>` | 選べる値 |

シートの `<head>` には、列の幅や印刷のように、そのシートだけの設定を書きました。`<book>` のすぐ下の `<head>` には、ブック全体で使うものを書きます。

## 「済み」のセルで、「済」を選べるようにする {#step2}

「済み」のセルに、`rule` で、決まりの名前を書きます。

```xml
<td class="text-center"></td> // [!code --]
<td class="text-center" rule="done"></td> // [!code ++]
```

作ってみて、豆腐の「済み」のセルを選んでください。右に ▼ が出て、押すと `済` を選べます。Delete キーを押すと、空に戻ります。

## 遊んでみる {#play}

- 作ったブックで、「済み」のセルに「はい」と打ってみる。決まりにない値なので、Excel が知らせを出して、「はい」は入りません。
- `<option>売り切れ</option>` を、`<option>済</option>` の下に足す。▼ から選べる値が、2つになります。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[買った物に線を引きます](/courses/basics-3/09-done)。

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
        <td>{{ item.name }}{{#if item.season}}（旬）{{/if}}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
        <td class="text-center" rule="done"></td>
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
