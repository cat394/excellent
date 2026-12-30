---
outline: 2
---

# 10. 買った物に線を引く

右端に「済み」の列を作ります。店で買った物に「済」を付けると、その行に線が引かれるようにします。

## 「済」を選べるようにする {#step1}

まず、セルを選んだら、▼ から「済」を選べるようにします。

```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}}
  {{const trip = {day: '4月5日', shop: '駅前のスーパー'} }}
  {{const items = [
    {name: '豆腐', price: 90, amount: 3},
    {name: '鮭（1切れ）', price: 220, amount: 5},
    {name: '菜の花', price: 180, amount: 2, season: true},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1}
  ]}}
  <head> // [!code ++]
    <rule name="done" type="list"> // [!code ++]
      <option>済</option> // [!code ++]
    </rule> // [!code ++]
  </head> // [!code ++]
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code --]
    <cell address="A2" colspan="4" class="text-center">{{ trip.day }} {{ trip.shop }}</cell> // [!code --]
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code ++]
    <cell address="A2" colspan="5" class="text-center">{{ trip.day }} {{ trip.shop }}</cell> // [!code ++]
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
        <td class="text-center" rule="done"></td> // [!code ++]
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
  </sheet>
</book>
```

`<rule>` は、「セルに入れてよいもの」の決まりです。Excel の「データの入力規則」と同じものです。ここでは「済」だけを選べる決まりを作り、`done` という名前を付けました。

決まりを使うセルに、`rule="done"` と書きます。

`<rule>` を書いたのは、`<sheet>` の中ではなく、`<book>` のすぐ下の `<head>` です。ブック全体で使うものを、ここに書きます。

## 「済」の行に線を引く {#step2}

次に、「済」が入った行の見た目を変えます。使うのは、Excel の「条件付き書式」と同じ `<condition>` です。

```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}}
  {{const trip = {day: '4月5日', shop: '駅前のスーパー'} }}
  {{const items = [
    {name: '豆腐', price: 90, amount: 3},
    {name: '鮭（1切れ）', price: 220, amount: 5},
    {name: '菜の花', price: 180, amount: 2, season: true},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1}
  ]}}
  <head>
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done"> // [!code ++]
      <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]" /> // [!code ++]
    </condition> // [!code ++]
  </head>
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" colspan="5" class="text-center">{{ trip.day }} {{ trip.shop }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th><th>金額</th><th>済み</th>
      </tr>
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

`<highlight>` に、いつ、どんな見た目にするかを書きます。

- `formula-r1c1` は、いつ変えるかです。`RC5` は「同じ行の、5列目」、つまり「済み」の列です。そこが「済」なら、という意味です。
- `class` は、どんな見た目にするかです。`line-through` で線を引き、文字を灰色にします。

買う物の行の5つのセル全部に、`condition="done"` を付けました。どのセルも「済み」の列を見るので、行ごと一緒に変わります。

作ってみて、豆腐の「済み」で `済` を選んでください。豆腐の行に、線が引かれます。Delete キーで消すと、元に戻ります。

## `{{#if}}` との違い {#difference}

| | いつ決まるか |
|---|---|
| `{{#if}}` | ブックを作るとき |
| `<condition>` | できたブックで、値を変えるたび |

旬かどうかは、作るときに決まっています。買ったかどうかは、店に行くまで分かりません。だから、使い分けています。

## できあがり {#done}

**買い物帖ができました。**

書き換える値は、いちばん上の3つにまとまっています。来週は、`title`、`trip`、`items` を書き換えるだけです。表の形や計算は、直しません。

中級で覚えたのは、次の5つです。

| | 書き方 |
|---|---|
| 変数 | `{{const title = '今週の買い物'}}` |
| リスト（配列） | `['豆腐', '菜の花']`、`{{ items[0] }}` |
| くり返し | `{{#each items as item}}` |
| まとまり（オブジェクト） | `{day: '4月5日'}`、`{{ trip.day }}` |
| 条件 | `{{#if item.season}}` |

## この先 {#next}

今は、値も、表の形も、1つの XML に書いています。[上級](/courses/advanced/01-open)では、値だけを別のファイルに分けて、XML を知らない人でも書けるようにします。同じ形の部品を、何枚ものシートで使い回す方法も覚えます。題材は、一週間の献立帖です。

## 完成したコード {#full}

```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}}
  {{const trip = {day: '4月5日', shop: '駅前のスーパー'} }}
  {{const items = [
    {name: '豆腐', price: 90, amount: 3},
    {name: '鮭（1切れ）', price: 220, amount: 5},
    {name: '菜の花', price: 180, amount: 2, season: true},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1}
  ]}}
  <head>
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]" />
    </condition>
  </head>
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" colspan="5" class="text-center">{{ trip.day }} {{ trip.shop }}</cell>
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
