---
outline: 2
---

# 10. 自分の買う物に変える

買う物にりんごを足して、「買う物」のシートも印刷できるようにします。そのあと、このブックを、自分の家の買い物に使える形に書き換えます。使うのは、ここまでに覚えたことだけです。

書き換えるコードは、折りたたんであります。先に自分で書いてみたいときは、開かずに進めてください。

## りんごを足す {#step1}

買う物に、りんごを足します。値段は150円、数は3です。

作り直すと、合計が1,870円になります。

::: details 書き換えるコード
```xml
{{const items = [
  {name: '豆腐', price: 90, amount: 2},
  {name: '鮭（1切れ）', price: 220, amount: 3},
  {name: '菜の花', price: 180, amount: 1, season: true},
  {name: '卵（10個）', price: 280, amount: 1},
  {name: 'ねぎ', price: 120, amount: 1} // [!code --]
  {name: 'ねぎ', price: 120, amount: 1}, // [!code ++]
  {name: 'りんご', price: 150, amount: 3} // [!code ++]
]}}
```
:::

## 印刷できるようにする {#step2}

「買う物」のシートも、A4 の紙に、横を1ページに収めて、紙の真ん中に印刷できるようにします。

印刷の設定は、[基礎①の9章](/courses/basics-1/09-print)で使いました。1枚目のシートにも書いてあります。下に出す文字は要らないので、`<print>` を1つで閉じます。

::: details 書き換えるコード
```xml
<sheet name="買う物">
  <head>
    <column address="A" width="24"/>
    <column address="B:E" width="12"/>
    <print paper="a4" fit-width="1" center="horizontal"/> // [!code ++]
  </head>
```
:::

「買う物」のシートで Ctrl+P を押して、印刷の見本を見てみてください。

## 自分の買う物にする {#mine}

今度は、このブックを、自分の家の買い物に使ってみましょう。

- `dishes` と `steps` を、次に作る献立に書き換える。
- `items` を、そのために買う物に書き換える。
- `meal` の日にちと店を変える。

作り直したら、買い物に行く前に、家にある物へ「済」を付けておくのもよい使い方です。

## できあがり {#done}

**献立と買う物が、1つのブックになりました。**

基礎③で覚えたのは、次の5つです。

| | 書き方 | 章 |
|---|---|---|
| 2枚目のシート | `<sheet>` をもう1つ書く | [3章](/courses/basics-3/03-sheet) |
| どの行でも同じ式 | `=RC[-2]*RC[-1]` | [5章](/courses/basics-3/05-formula) |
| 真偽値と条件 | `season: true` と、`{{#if item.season}}` … `{{/if}}` | [7章](/courses/basics-3/07-if) |
| 選べるセル | `<rule>` と、セルの `rule` | [8章](/courses/basics-3/08-rule) |
| 変わる見た目 | `<condition>` と、セルの `condition` | [9章](/courses/basics-3/09-done) |

忘れたら、この表から戻ってきてください。

## この先 {#next}

XML の上のほうに、値がたくさん並ぶようになりました。[基礎④](/courses/basics-4/01-open)では、値だけを別のファイルに分けて、XML を知らない人でも書き換えられるようにします。1日だった献立も、一週間分に育てます。

## 完成したコード {#full}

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
    {name: 'ねぎ', price: 120, amount: 1},
    {name: 'りんご', price: 150, amount: 3}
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
      <print paper="a4" fit-width="1" center="horizontal"/>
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
