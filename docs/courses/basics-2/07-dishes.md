---
outline: 2
---

<script setup>
import RowsAndObjects from '../../figures/RowsAndObjects.vue'
</script>

# 7. 料理を並べる

ここからは、上の献立の表を直していきます。目指すのは、料理を1行書くだけで、表の行が増える形です。

この章では、その準備として、XML に直接書いている情報を、変数にまとめていきます。

今の表には、料理の値が、`<tr>` と `<td>` の間に散らばっています。

```xml
<tr>
  <td><img src="images/gohan.png" height="3.3"/></td>
  <td>ごはん</td>
  <td format='0"分"'>60</td>
</tr>
```

画像の場所、料理の名前、できるまでにかかる時間といった関連する値を、オブジェクトと配列を組み合わせて、まとめます。

## 1つの行を、オブジェクトにする {#step1}

1つの行には、絵、料理の名前、時間という、種類の違う3つの値があります。種類の違う値を集めるのは、オブジェクトでした。それぞれの列にキーを付けます。

<RowsAndObjects kind="object" />

## 行の並びを、配列にする {#step2}

ほかの行も、同じ形のオブジェクトにします。どれも同じ「料理」が並んでいるので、今度は配列です。下の図の、配列の左にある数字は、取り出すときに使う番号です。

<RowsAndObjects kind="array" />

この配列に、`dishes` という名前を付けます。

```xml
{{const meal = {day: '4月5日', people: 3} }}
{{const dishes = [ // [!code ++]
  {picture: 'images/gohan.png', name: 'ごはん', minutes: 60}, // [!code ++]
  {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15}, // [!code ++]
  {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20} // [!code ++]
]}} // [!code ++]
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く']}}
```

長くなるので、1つの料理を1行に書きました。`,` の後ろで、改行してかまいません。最後の料理の後ろには、`,` は要りません。

## 番号とキーで取り出す {#step3}

取り出すときは、配列の番号と、オブジェクトのキーを続けて書きます。番号でどの料理かを選び、キーでその料理のどの値かを選びます。ごはんは、配列の1つ目なので、0番です。

| 書いたもの | 取り出せる値 |
|---|---|
| `dishes[0]` | `{picture: 'images/gohan.png', name: 'ごはん', minutes: 60}` |
| `dishes[0].picture` | `'images/gohan.png'` |
| `dishes[0].name` | `'ごはん'` |
| `dishes[0].minutes` | `60` |

表の値を、全部これに書き換えます。

```xml
<tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
  <th>絵</th><th>料理</th><th>時間</th>
</tr>
<tr>
  <td><img src="images/gohan.png" height="3.3"/></td> // [!code --]
  <td>ごはん</td> // [!code --]
  <td format='0"分"'>60</td> // [!code --]
  <td><img src="{{ dishes[0].picture }}" height="3.3"/></td> // [!code ++]
  <td>{{ dishes[0].name }}</td> // [!code ++]
  <td format='0"分"'>{{ dishes[0].minutes }}</td> // [!code ++]
</tr>
<tr>
  <td><img src="images/misoshiru.png" height="3.3"/></td> // [!code --]
  <td>豆腐の味噌汁</td> // [!code --]
  <td format='0"分"'>15</td> // [!code --]
  <td><img src="{{ dishes[1].picture }}" height="3.3"/></td> // [!code ++]
  <td>{{ dishes[1].name }}</td> // [!code ++]
  <td format='0"分"'>{{ dishes[1].minutes }}</td> // [!code ++]
</tr>
<tr>
  <td><img src="images/yakizake.png" height="3.3"/></td> // [!code --]
  <td>焼き鮭</td> // [!code --]
  <td format='0"分"'>20</td> // [!code --]
  <td><img src="{{ dishes[2].picture }}" height="3.3"/></td> // [!code ++]
  <td>{{ dishes[2].name }}</td> // [!code ++]
  <td format='0"分"'>{{ dishes[2].minutes }}</td> // [!code ++]
</tr>
<tr class="h-24">
  <td></td>
  <td>合計</td>
  <td type="formula" format='0"分"'>=SUM(C4:C6)</td>
</tr>
```

`src` のような属性の中にも、`{{ }}` を書けます。3章で、シートの `name` に書いたのと同じです。

## 遊んでみる {#play}

- `dishes` の中の、ごはんの `60` を `50` に変える。
- 焼き鮭の名前を「鮭の塩焼き」に変える。

どちらも、上の配列だけを直せば、表が変わります。

試し終わったら、元に戻しておきます。次は、[この表をくり返しで書きます](/courses/basics-2/08-rows)。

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
      <tr>
        <td><img src="{{ dishes[0].picture }}" height="3.3"/></td>
        <td>{{ dishes[0].name }}</td>
        <td format='0"分"'>{{ dishes[0].minutes }}</td>
      </tr>
      <tr>
        <td><img src="{{ dishes[1].picture }}" height="3.3"/></td>
        <td>{{ dishes[1].name }}</td>
        <td format='0"分"'>{{ dishes[1].minutes }}</td>
      </tr>
      <tr>
        <td><img src="{{ dishes[2].picture }}" height="3.3"/></td>
        <td>{{ dishes[2].name }}</td>
        <td format='0"分"'>{{ dishes[2].minutes }}</td>
      </tr>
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
