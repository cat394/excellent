---
outline: 2
---

# 5. 作る順番をくり返しで書く

作る順番は、これから増えることがあります。増えるたびに `<tr>` を書き足さなくても、配列に値を足すだけで、表の行も増えるようにします。

今は、1つの順番に、1つずつ `<tr>` を書いています。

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

違うのは、`steps` から値を取るための番号だけで、行の形は同じです。このような場面で、配列に入っている値を1つずつ自動的に取り出してくれる機能があったら便利ですよね。excellent には、それを行うための書き方があります。

## 行をくり返す {#step1}

くり返すときは、`{{#each 配列 as 名前}}` と書きます。配列から値を1つずつ取り出して、付けた名前に入れながら、`{{/each}}` までの間に書いたものをくり返します。

下の例を見てください。`{{#each steps as step}}` と書いたので、`steps` から取り出した値が、`step` という名前に1つずつ入ります。間の行に `{{ step }}` と書けば、その場所に、取り出した値が入ります。

今までの3つの行は残したまま、その下に足してみましょう。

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

番号で書いた前のコードと、結果は同じです。それでいて、9行あったコードが、5行に短くなりました。

`{{#each}}` から `{{/each}}` までのように、始まりと終わりで中身を囲む書き方を、**ブロック**といいます。くり返すブロックは、**#eachブロック**と呼びます。

足したコードの意味をまとめると、次のとおりです。

| 書いたもの | 意味 |
|---|---|
| `#each` | 「くり返します」と、excellent に伝える言葉 |
| `steps` | くり返す配列 |
| `as step` | 取り出した値に、`step` という名前を付ける。名前は自分で決める |
| `{{/each}}` | くり返すのは、ここまで |

## 1回ずつ見てみる {#rounds}

`{{#each}}` と `{{/each}}` の間に書いた行が、配列に並べた数だけくり返されます。`step` には、0番から順に、値が1つずつ入ります。

| 回 | `step` に入る値 | できる行 |
|---|---|---|
| 1回目 | `steps[0]` | `<td>ごはんを炊く</td>` |
| 2回目 | `steps[1]` | `<td>味噌汁を作る</td>` |
| 3回目 | `steps[2]` | `<td>鮭を焼く</td>` |

`steps` は配列の名前、`step` はそこから取り出した1つの名前です。`s` が付くかどうかで、全部のほうか、1つのほうかを見分けられます。

## 前に書いた行を消す {#remove}

くり返しだけで同じ行ができるので、番号で書いていた3つの行は、もう要りません。消しておきます。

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

作り直すと、作る順番は3行に戻ります。

## 遊んでみる {#play}

最後に、お茶をいれる順番を足してみましょう。

```xml
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く']}} // [!code --]
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', 'お茶をいれる']}} // [!code ++]
```

表が4行になりました。`<tr>` は、どこも直していません。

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
