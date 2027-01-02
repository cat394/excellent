---
outline: 2
---

# 8. 料理の表をくり返しで書く

献立の表でも、`{{#each}}` を使って、`dishes` から料理を1つずつ取り出し、行を作ります。この章が終わると、`dishes` に料理を足すだけで、表の行も増えるようになります。

前の章で、3つの行は同じ形になり、違うのは番号だけになりました。5章で、作る順番の行を書き換える前と同じ形です。

## 料理を1つずつ取り出す {#step1}

[5章](/courses/basics-2/05-each)と同じように、料理の行を1つだけ書いて、その行を `{{#each}}` と `{{/each}}` で囲みます。

値を取り出す配列は、`dishes` です。`{{#each dishes as dish}}` と書いて、取り出した1つの料理に、`dish` という名前を付けます。すると、料理の名前は、番号を使わずに `{{ dish.name }}` と書けます。

```xml
<tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
  <th>絵</th><th>料理</th><th>時間</th>
</tr>
{{#each dishes as dish}} // [!code ++]
<tr>
  <td><img src="{{ dishes[0].picture }}" height="3.3"/></td> // [!code --]
  <td>{{ dishes[0].name }}</td> // [!code --]
  <td format='0"分"'>{{ dishes[0].minutes }}</td> // [!code --]
  <td><img src="{{ dish.picture }}" height="3.3"/></td> // [!code ++]
  <td>{{ dish.name }}</td> // [!code ++]
  <td format='0"分"'>{{ dish.minutes }}</td> // [!code ++]
</tr>
<tr> // [!code --]
  <td><img src="{{ dishes[1].picture }}" height="3.3"/></td> // [!code --]
  <td>{{ dishes[1].name }}</td> // [!code --]
  <td format='0"分"'>{{ dishes[1].minutes }}</td> // [!code --]
</tr> // [!code --]
<tr> // [!code --]
  <td><img src="{{ dishes[2].picture }}" height="3.3"/></td> // [!code --]
  <td>{{ dishes[2].name }}</td> // [!code --]
  <td format='0"分"'>{{ dishes[2].minutes }}</td> // [!code --]
</tr> // [!code --]
{{/each}} // [!code ++]
<tr class="h-24">
  <td></td>
  <td>合計</td>
  <td type="formula" format='0"分"'>=SUM(C4:C6)</td>
</tr>
```

1回目の `dish` には、`dishes[0]`、つまりごはんのオブジェクトが入ります。だから、`{{ dish.name }}` は「ごはん」に、`{{ dish.minutes }}` は「60」に置き換わります。2回目は豆腐の味噌汁、3回目は焼き鮭です。

合計の行は、`{{/each}}` の**下**に残します。くり返しの中に入れると、料理の数だけ、合計の行もできてしまいます。

## 遊んでみる {#play}

時間のセルに、`class="text-center"` を足してみましょう。

```xml
<td format='0"分"'>{{ dish.minutes }}</td> // [!code --]
<td class="text-center" format='0"分"'>{{ dish.minutes }}</td> // [!code ++]
```

1か所を直しただけで、3品とも、時間が真ん中にそろいます。

試し終わったら、元に戻しておきます。次は、料理が増えても直さなくてよいように、[合計の式を書き換えます](/courses/basics-2/09-total)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3} }}
  {{const dishes = [
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20}
  ]}}
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く']}}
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
        <td><img src="{{ dish.picture }}" height="3.3"/></td>
        <td>{{ dish.name }}</td>
        <td format='0"分"'>{{ dish.minutes }}</td>
      </tr>
      {{/each}}
      <tr class="h-24">
        <td></td>
        <td>合計</td>
        <td type="formula" format='0"分"'>=SUM(C4:C6)</td>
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
</book>
```
:::
