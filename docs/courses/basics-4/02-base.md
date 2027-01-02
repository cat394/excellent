---
outline: 2
---

# 2. 基礎③のブックを用意する

これから育てていく、基礎③のブックを用意します。一緒に、基礎③で使った書き方をおさらいします。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`練習4` という名前のフォルダーを作ります。基礎④で作るファイルは、全部ここに入れます。

   準備が終わると、フォルダーの中は次のようになります。

   ```text
   練習4
   ├─ 今日の献立.xml
   └─ images
      ├─ gohan.png
      ├─ misoshiru.png
      ├─ yakizake.png
      ├─ nanohana.png
      └─ dashimaki.png
   ```

2. 1章で使った `basics-4` フォルダーから、`images` フォルダーを `練習4` フォルダーにコピーします。

3. メモ帳に次のコードを貼り付けて、`練習4` フォルダーに `今日の献立.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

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

4. `excellent.xlsm` の「ブックを作る」を押し、`練習4` フォルダーの `今日の献立.xml` を選びます。

「今日の献立」と「買う物」の、2枚のシートができました。

## 前回のおさらい {#remember}

| 書いたもの | 意味 | 参照 |
|---|---|---|
| 2つ目の `<sheet>` | 2枚目のシート。`<book>` のすぐ下の変数は、どのシートでも使える | [基礎③の3章](/courses/basics-3/03-sheet) |
| `=RC[-2]*RC[-1]` | 同じ行の、2つ左と1つ左をかける | [基礎③の5章](/courses/basics-3/05-formula) |
| `{{#if item.season}}` … `{{/if}}` | `season` が `true` のときだけ、間にあるものをセルに書く | [基礎③の7章](/courses/basics-3/07-if) |
| `<rule>` と `rule="done"` | ▼ から「済」を選べる | [基礎③の8章](/courses/basics-3/08-rule) |
| `<condition>` と `condition="done"` | 「済」のとき、線を引く | [基礎③の9章](/courses/basics-3/09-done) |

変数、配列、くり返し、オブジェクトは、[基礎③の2章](/courses/basics-3/02-base#remember)に表があります。

## 遊んでみる {#play}

次の3つを、上から順に書き換えてみましょう。

- 店を、「商店街」に変える。
- 卵の数を、`1` から `2` に変える。買う物の合計が「2,150円」になります。
- 「済」のほかに、「売り切れ」も選べるようにする。

::: details 書き換えるコード
```xml
{{const meal = {day: '4月5日', people: 3, shop: '駅前のスーパー'} }} // [!code --]
{{const meal = {day: '4月5日', people: 3, shop: '商店街'} }} // [!code ++]
```

```xml
{name: '卵（10個）', price: 280, amount: 1}, // [!code --]
{name: '卵（10個）', price: 280, amount: 2}, // [!code ++]
```

```xml
<rule name="done" type="list">
  <option>済</option>
  <option>売り切れ</option> // [!code ++]
</rule>
```
:::

試し終わったら、下の「ここまでのコード」に戻しておきます。

次は、[タイトルを別のファイルに移します](/courses/basics-4/03-title)。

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
    {name: 'ねぎ', price: 120, amount: 1},
    {name: 'りんご', price: 150, amount: 3}
  ]}}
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
:::
