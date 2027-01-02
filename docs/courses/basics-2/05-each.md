---
outline: 2
---

# 5. 作る順番をくり返しで書く

この章では、配列の値を1つずつ取り出して、表の行を作る方法を学びます。

前の章では、配列の値を、1つずつ番号を書いて取り出しました。ただ、これだと、作る順番が増えるたびに、`<tr>` と番号を書き足すことになり、手間です。

今は、次のように、値1つにつき、`<tr>` を1つ書いています。

```xml
<tr class="h-24">
  <td>{{ steps[0] }}</td>
</tr>
<tr class="h-24">
  <td>{{ steps[1] }}</td>
</tr>
<tr class="h-24">
  <td>{{ steps[2] }}</td>
</tr>
```

違うのは、`steps` から値を取り出す番号だけで、行の形は同じです。このような場面では、配列に入っている値を1つずつ取り出してくれる機能があると便利です。

excellent には、それを行うための書き方があります。

## 配列の値を1つずつ取り出す {#step1}

配列の値を1つずつ取り出すには、`{{#each 配列 as 名前}}` と `{{/each}}` を使います。この2つの間には、表の行を1つだけ書いておきます。

excellent は、配列から値を1つ取り出して、`名前` に入れ、その値を使って行を1つ作ります。次の値を取り出したら、また行を1つ作ります。このように、値を取り出して行を作ることを、配列の値の数だけくり返します。

下の例を見てください。`{{#each steps as step}}` と書いたので、`steps` から取り出した値が、`step` という名前に1つずつ入ります。間の行に `{{ step }}` と書けば、その場所に、取り出した値が入ります。

正直、説明だけだと、よく分からないと思います。実際に書いて、確かめてみましょう。

今までの3つの行は残したまま、その下にコードを足します。

```xml
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>作る順番</th>
  </tr>
  <tr class="h-24">
    <td>{{ steps[0] }}</td>
  </tr>
  <tr class="h-24">
    <td>{{ steps[1] }}</td>
  </tr>
  <tr class="h-24">
    <td>{{ steps[2] }}</td>
  </tr>
  {{#each steps as step}} // [!code ++]
  <tr class="h-24"> // [!code ++]
    <td>{{ step }}</td> // [!code ++]
  </tr> // [!code ++]
  {{/each}} // [!code ++]
</table>
```

作ってみると、今までの3行の下に、同じ3行がもう一度並びます。下の3行が、`{{#each}}` から `{{/each}}` までの部分でできた行です。

番号で書いた前のコードと、結果は同じですが、コードは短くなりました。

足したコードの意味をまとめると、次のとおりです。

| 書いたもの | 意味 |
|---|---|
| `#each` | 「配列の値を1つずつ取り出します」と、excellent に伝える言葉 |
| `steps` | 値を取り出す配列 |
| `as step` | 取り出した値に、`step` という名前を付ける。名前は自分で決める |
| `{{/each}}` | 値を取り出すたびに作る行は、ここまで |

## 1回ずつ見てみる {#rounds}

`{{#each}}` と `{{/each}}` の間に書いた行は、配列に入っている値の数だけ作られます。`steps` には値が3つ入っているので、行も3つできます。`step` には、0番から順に、値が1つずつ入ります。

| 回 | `step` に入る値 | できる行 |
|---|---|---|
| 1回目 | `steps[0]` | `<td>ごはんを炊く</td>` |
| 2回目 | `steps[1]` | `<td>味噌汁を作る</td>` |
| 3回目 | `steps[2]` | `<td>鮭を焼く</td>` |

`steps` は配列の名前、`step` は、そこから取り出した1つの値の名前です。`s` が付くほうが全部、付かないほうが1つ、と見分けられます。

## 前に書いた行を消す {#remove}

`{{#each}}` から `{{/each}}` までの部分だけで、同じ3つの行ができるので、番号で書いていた3つの行は、もう要りません。消しておきます。

```xml
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>作る順番</th>
  </tr>
  <tr class="h-24"> // [!code --]
    <td>{{ steps[0] }}</td> // [!code --]
  </tr> // [!code --]
  <tr class="h-24"> // [!code --]
    <td>{{ steps[1] }}</td> // [!code --]
  </tr> // [!code --]
  <tr class="h-24"> // [!code --]
    <td>{{ steps[2] }}</td> // [!code --]
  </tr> // [!code --]
  {{#each steps as step}}
  <tr class="h-24">
    <td>{{ step }}</td>
  </tr>
  {{/each}}
</table>
```

ブックを作り直すと、作る順番は3行に戻ります。

## 遊んでみる {#play}

`steps` の最後に、「お茶をいれる」を足してみましょう。

```xml
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く']}} // [!code --]
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', 'お茶をいれる']}} // [!code ++]
```

作る順番が4行になりました。`<tr>` を書き足さなくても、配列に値を足すだけで、表の行が増えるようになっています。

試し終わったら、元に戻しておきます。次は、題名の下に[日にちと人数を書きます](/courses/basics-2/06-object)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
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
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      <tr>
        <td><img src="images/gohan.png" height="3.3"/></td>
        <td>ごはん</td>
        <td format='0"分"'>60</td>
      </tr>
      <tr>
        <td><img src="images/misoshiru.png" height="3.3"/></td>
        <td>豆腐の味噌汁</td>
        <td format='0"分"'>15</td>
      </tr>
      <tr>
        <td><img src="images/yakizake.png" height="3.3"/></td>
        <td>焼き鮭</td>
        <td format='0"分"'>20</td>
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
