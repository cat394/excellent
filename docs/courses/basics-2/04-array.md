---
outline: 2
---

# 4. 作る順番を並べる

どれから作るかを決めておくと、台所で迷いません。献立の表の下に、次の小さな表を足します。

| 作る順番 |
|---|
| ごはんを炊く |
| 味噌汁を作る |
| 鮭を焼く |

はじめは、今までと同じ書き方で表を作ります。そのあと、3つの文字を1つの変数に入れて、表から取り出す形に変えます。

## 表をもう1つ置く {#table}

まずは、基礎①と同じ書き方で、小さな表を足します。1つ目の `</table>` の下に書きます。

```xml
  </table>
  <table address="A+2" class="align-middle border border-[#CFCCC2]"> // [!code ++]
    <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code ++]
      <th>作る順番</th> // [!code ++]
    </tr> // [!code ++]
    <tr class="h-24"> // [!code ++]
      <td>ごはんを炊く</td> // [!code ++]
    </tr> // [!code ++]
    <tr class="h-24"> // [!code ++]
      <td>味噌汁を作る</td> // [!code ++]
    </tr> // [!code ++]
    <tr class="h-24"> // [!code ++]
      <td>鮭を焼く</td> // [!code ++]
    </tr> // [!code ++]
  </table> // [!code ++]
</sheet>
```

`address="A+2"` は、「A 列で、ここまでに書いたいちばん下の行から、2行下」という意味です。献立の表の下を1行空けて、作る順番の表が始まります。

`A9` と書いても、今は同じ場所です。でも `A+2` なら、後で料理が増えて献立の表が長くなっても、いつも1行空いた所に置けます。

色と線は、献立の表と同じ `class` です。

## 1つの名前で、全部を呼ぶ {#array}

この3つの文字も、変数にしておきます。前の章と同じように書くと、3つの変数が要ります。

```xml
{{const step1 = 'ごはんを炊く'}}
{{const step2 = '味噌汁を作る'}}
{{const step3 = '鮭を焼く'}}
```

1つ増えるたびに、新しい名前を考えることになります。3つとも同じ「作る順番」なので、1つずつ名前を付ける代わりに、全部を並べたものに、`steps` という名前を1つだけ付けます。

このように、値を順番に並べたものを、**配列**といいます。

## 配列を作る {#step1}

配列は、角かっこ `[ ]` で囲んで作ります。`title` の下に、次の1行を足します。

```xml
{{const title = '今日の献立'}}
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く']}} // [!code ++]
```

`=` の左が名前、右が値なのは、`title` と同じです。右側だけが、新しい書き方です。

| 書いたもの | 意味 |
|---|---|
| `[` と `]` | 配列の始まりと終わり |
| `'ごはんを炊く'` など | 配列に並べる値 |
| `,` | 値と値の区切り |

## 番号で取り出す {#index}

配列の値には、前から順に番号が付いています。番号は、0から数えます。

| 番号 | 値 |
|---|---|
| 0 | ごはんを炊く |
| 1 | 味噌汁を作る |
| 2 | 鮭を焼く |

値を取り出すときは、配列の名前の後ろに、`[ ]` で番号を書きます。`{{ steps[0] }}` は、「ごはんを炊く」に置き換わります。

```xml
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>作る順番</th>
  </tr>
  <tr class="h-24">
    <td>ごはんを炊く</td> // [!code --]
    <td>{{ steps[0] }}</td> // [!code ++]
  </tr>
  <tr class="h-24">
    <td>味噌汁を作る</td> // [!code --]
    <td>{{ steps[1] }}</td> // [!code ++]
  </tr>
  <tr class="h-24">
    <td>鮭を焼く</td> // [!code --]
    <td>{{ steps[2] }}</td> // [!code ++]
  </tr>
</table>
```

作ってみると、前と同じ、3行の表ができます。

## 遊んでみる {#play}

配列の中の `'味噌汁を作る'` と `'鮭を焼く'` を入れ替えて、作り直してみてください。表の順番も入れ替わります。

試し終わったら、元に戻しておきます。次は、この3行を[くり返しで書きます](/courses/basics-2/05-each)。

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
      <tr class="h-24">
        <td>{{ steps[0] }}</td>
      </tr>
      <tr class="h-24">
        <td>{{ steps[1] }}</td>
      </tr>
      <tr class="h-24">
        <td>{{ steps[2] }}</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
