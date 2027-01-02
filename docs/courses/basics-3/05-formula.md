---
outline: 2
---

# 5. 1行ずつ金額を計算する

表の右に「金額」の列を足して、値段と数をかけた答えを出します。次の表が、この章の完成イメージです。太字の金額が、この章で増える所です。値段や数を変えると、金額も変わります。

```sheet 3
| 買う物 | 値段 | 数 | 金額 |
| 豆腐 | 90円 | 2 | **180円** |
| 鮭（1切れ） | 220円 | 3 | **660円** |
| 菜の花 | 180円 | 1 | **180円** |
| 卵（10個） | 280円 | 1 | **280円** |
| ねぎ | 120円 | 1 | **120円** |
```

## 金額の列を足す {#step1}

豆腐は4行目にあるので、金額は `=B4*C4` です。まず、この式を書いた列を足してみましょう。

```xml
  <column address="A" width="24"/>
  <column address="B:C" width="12"/> // [!code --]
  <column address="B:D" width="12"/> // [!code ++]
</head>
<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">買う物</cell> // [!code --]
<cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.shop }}</cell> // [!code --]
<cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">買う物</cell> // [!code ++]
<cell address="A2" colspan="4" class="text-center">{{ meal.day }} {{ meal.shop }}</cell> // [!code ++]
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>買う物</th><th>値段</th><th>数</th> // [!code --]
    <th>買う物</th><th>値段</th><th>数</th><th>金額</th> // [!code ++]
  </tr>
  {{#each items as item}}
  <tr class="h-24">
    <td>{{ item.name }}</td>
    <td format='#,##0"円"'>{{ item.price }}</td>
    <td class="text-center">{{ item.amount }}</td>
    <td type="formula" format='#,##0"円"'>=B4*C4</td> // [!code ++]
  </tr>
  {{/each}}
</table>
```

列が1つ増えたので、題名と日にちの `colspan` を4に変えました。列の幅も、D 列まで決めています。

作ってみると、豆腐の金額は 180円になりました。ところが、鮭も、菜の花も、ほかの行も、全部 180円です。

`<tr>` は1回しか書いていないので、くり返しでできた5つの行に、同じ式が入ります。どの行も、豆腐の値段と数をかけてしまっています。鮭は5行目なので、正しくは `=B5*C5` です。

## どの行でも正しく計算できる式にする {#step2}

そこで、合計の式で使った、`R` と `C` の書き方を使います。`R[-1]C` は「1つ上の行の、同じ列」でした。今度は、左のセルを見ます。

```text
=RC[-2]*RC[-1]
```

| 書いたもの | 意味 | 金額の列から見ると |
|---|---|---|
| `RC[-2]` | 同じ行の、2つ左 | 値段 |
| `RC[-1]` | 同じ行の、1つ左 | 数 |

`R` の後ろに何も書かないと、式を書いたセルと同じ行になります。これなら、豆腐の行でも、鮭の行でも、同じ式で計算できます。

`type` は、合計のときと同じ `formula-r1c1` にします。

```xml
<td class="text-center">{{ item.amount }}</td>
<td type="formula" format='#,##0"円"'>=B4*C4</td> // [!code --]
<td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td> // [!code ++]
```

作ってみると、豆腐は 180円、鮭は 660円と、行ごとの金額になりました。

## 遊んでみる {#play}

作ったブックで、金額のセルを順番に選んで、上の数式バーを見てください。豆腐の行は `=B4*C4`、鮭の行は `=B5*C5` です。書いた式は1つなのに、行ごとに正しい番地になっています。

次は、[買う物の合計を出します](/courses/basics-3/06-total)。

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
    {name: '菜の花', price: 180, amount: 1},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1}
  ]}}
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
      <column address="B:D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">買う物</cell>
    <cell address="A2" colspan="4" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th><th>金額</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
