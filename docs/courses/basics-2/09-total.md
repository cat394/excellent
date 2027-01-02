---
outline: 2
---

# 9. 料理が増えても直さない合計にする

菜の花のおひたしを足して、4品の献立にします。表の行だけでなく、合計も一緒に増えるようにします。

## 料理を1品足す {#add}

献立の表の行は、`dishes` の料理の数だけできるので、書き足すのは `dishes` に1行、`steps` に1つだけです。一緒に足してみましょう。

```xml
{{const dishes = [
  {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
  {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
  {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20} // [!code --]
  {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20}, // [!code ++]
  {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10} // [!code ++]
]}}
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く']}} // [!code --]
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる']}} // [!code ++]
```

焼き鮭は最後の料理ではなくなったので、行の終わりに `,` を足しました。

作ってみると、表が4品になりました。`<tr>` は、どこも直していません。また、作る順番の表も、1行下がっています。4章で、場所を `A+2` と書いておいたからです。

ところが、合計は 95分のままです。菜の花のおひたしの 10分が入っていません。

合計の式は、`=SUM(C4:C6)` です。足しているのは6行目までなので、7行目にできた菜の花のおひたしは、数えられていません。`C4:C7` に直せば合いますが、これでは、料理を足すたびに、式も直すことになってしまいます。

## 自分から見た場所で書く {#step1}

そこで、行が増えても合計を出せる式にします。料理が何品になっても、次の2つは変わりません。

- 1品目は、いつも4行目にある。
- 最後の料理は、いつも合計の1つ上にある。

これを、そのまま式にします。

```text
=SUM(R4C:R[-1]C)
```

`R` は行（Row）、`C` は列（Column）のことです。

| 書いたもの | 意味 |
|---|---|
| `R4C` | 4行目の、同じ列 |
| `R[-1]C` | 1つ上の行の、同じ列 |
| `:` | 左のセルから、右のセルまで |

`R4` のように、数だけを書くと、シートの4行目です。`R[-1]` のように `[ ]` で囲むと、自分のセルから見て1つ上の行です。

`C` の後ろに何も書かないと、自分のセルと同じ列になります。合計のセルは C 列にあるので、時間の列を足すことになります。

## 式を書き換える {#step2}

このように、`R` と `C` を使って式を書くときは、`type` を `formula-r1c1` にします。

```xml
<tr class="h-24">
  <td></td>
  <td>合計</td>
  <td type="formula" format='0"分"'>=SUM(C4:C6)</td> // [!code --]
  <td type="formula-r1c1" format='0"分"'>=SUM(R4C:R[-1]C)</td> // [!code ++]
</tr>
```

作ってみると、合計が 105分になりました。菜の花のおひたしも、数えられています。

合計のセルを選んで、上の数式バーを見てください。いつもの `=SUM(C$4:C7)` という形で出ます。`$` は、「この番地は動かない」という Excel の印です。

これで、料理を足すときに直すのは、`dishes` と `steps` だけになりました。

次は、[もう1品増やして、仕上げます](/courses/basics-2/10-add)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3} }}
  {{const dishes = [
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
    {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10}
  ]}}
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる']}}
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
</book>
```
:::
