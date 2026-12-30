---
outline: 2
---

# 10. 料理を増やす

だし巻き卵を足して、5品の献立を完成させます。そのあと、自分の家の献立に変えます。使うのは、ここまでに覚えたことだけです。

## だし巻き卵を足す {#step1}

献立の表に、もう1品足します。緑の行が、足す行です。

| 絵 | 料理 | 時間 |
|---|---|---|
| 菜の花のおひたしの絵 | 菜の花のおひたし | 10分 |
| <i class="added"></i>だし巻き卵の絵 | だし巻き卵 | 15分 |
| | 合計 | 120分 |

前の章と同じで、書き足すのは `dishes` と `steps` です。絵は `images/dashimaki.png` を使い、作る順番の最後には「卵を焼く」を足します。

::: details 書き換えるコード
```xml
{{const dishes = [
  {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
  {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
  {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
  {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10} // [!code --]
  {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10}, // [!code ++]
  {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15} // [!code ++]
]}}
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる']}} // [!code --]
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}} // [!code ++]
```
:::

## 絵を少し小さくする {#step2}

5品になって、表が縦に長くなりました。絵の高さを、3.3 cm から 2.5 cm にします。

```xml
{{#each dishes as dish}}
<tr>
  <td><img src="{{ dish.picture }}" height="3.3"/></td> // [!code --]
  <td><img src="{{ dish.picture }}" height="2.5"/></td> // [!code ++]
  <td>{{ dish.name }}</td>
  <td format='0"分"'>{{ dish.minutes }}</td>
</tr>
{{/each}}
```

直すのは1か所です。5枚の絵が、全部小さくなりました。

## 自分の献立にする {#mine}

今度は、自分の家の献立にしてみましょう。

- `dishes` を、今日食べた物や、明日作る物に書き換える。
- 自分で撮った写真を `images` フォルダーに入れて、その名前を `picture` に書く。
- `meal` の日にちと人数を変える。

書き換えるのは、いちばん上の `title`、`meal`、`dishes`、`steps` だけです。`<sheet>` から下は、何品になっても、そのまま使えます。

## できあがり {#done}

**料理を1行足すだけで、表も合計も増える献立になりました。**

基礎②で覚えたのは、次の5つです。

| | 書き方 | 章 |
|---|---|---|
| 変数 | `{{const title = '今日の献立'}}`、`{{ title }}` | [3章](/courses/basics-2/03-const) |
| 配列 | `['ごはんを炊く', '味噌汁を作る']`、`{{ steps[0] }}` | [4章](/courses/basics-2/04-array) |
| くり返し | `{{#each steps as step}}` … `{{/each}}` | [5章](/courses/basics-2/05-each) |
| オブジェクト | `{day: '4月5日', people: 3}`、`{{ meal.day }}` | [6章](/courses/basics-2/06-object) |
| 自分から見た場所で書く式 | `=SUM(R4C:R[-1]C)` | [9章](/courses/basics-2/09-total) |

忘れたら、この表から戻ってきてください。

## この先 {#next}

献立が決まると、次は買い物です。[基礎③](/courses/basics-3/01-open)では、このブックに、買う物のシートを足します。値段と数から金額を計算して、買った物には線を引けるようにします。

## 完成したコード {#full}

```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3} }}
  {{const dishes = [
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
    {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10},
    {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15}
  ]}}
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}}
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
</book>
```
