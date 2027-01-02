---
outline: 2
---

# 9. 合計の式を、料理が増えても使える形にする

菜の花のおひたしを足して、4品の献立にします。表の行だけでなく、合計も一緒に増えるようにします。

## 料理を1品足す {#add}

献立の表の行は、`dishes` の料理の数だけできるので、書き足すのは `dishes` に1行、`steps` に1つだけです。この2か所に、菜の花のおひたしを足してみましょう。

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

ブックを作ってみると、表が4品になりました。`<tr>` は、どこも直していません。

ところが、合計は 95分のままです。菜の花のおひたしの 10分が入っていません。

合計の式は、`=SUM(C4:C6)` です。足しているのは6行目までなので、7行目にできた菜の花のおひたしは、数えられていません。`C4:C7` に直せば合いますが、これでは、料理を足すたびに、式も直すことになってしまいます。

## 行が増えても使える番地の書き方 {#step1}

そこで、行が増えても合計を出せる式にします。料理が何品になっても、次の2つは変わりません。

- 1品目は、いつも4行目にある。
- 最後の料理は、いつも合計の1つ上にある。

ところが、`C6` のような書き方では、「合計の1つ上」を表せません。料理が増えても、`C6` は C 列の6行目を指したままだからです。

Excel の番地の書き方には、`C6` のほかに、`R` と `C` を使うものもあります。`R` は行（Row）、`C` は列（Column）のことです。`C4` の `C` は C 列という意味でしたが、この書き方の `C` は「列」という意味なので、気を付けてください。

`R` と `C` の後ろに何を書くかで、どの行、どの列を指すかが決まります。

| 後ろに書くもの | 例 | 意味 |
|---|---|---|
| 数だけ | `R4` | シートの4行目 |
| `[ ]` で囲んだ数 | `R[-1]` | 式を書いたセルの、1つ上の行 |
| 何も書かない | `C` | 式を書いたセルと、同じ列 |

`[ ]` の中の数は、式を書いたセルから、いくつ離れているかを表します。下の行と右の列は `1`、`2` のように、上の行と左の列は `-1`、`-2` のように、`-` を付けて書きます。

たとえば、D10 のセルに式を書いたときは、次のようになります。

| 書いたもの | 意味 | 指す所 |
|---|---|---|
| `R[1]` | 1つ下の行 | 11行目 |
| `C[1]` | 1つ右の列 | E 列 |
| `R[1]C[1]` | 1つ下の行の、1つ右の列 | E11 のセル |
| `R[1]C` | 1つ下の行の、同じ列 | D11 のセル |
| `RC[1]` | 同じ行の、1つ右の列 | E10 のセル |

このように、`R` と `C` を続けて書くと、1つのセルを指す番地になります。

4品の表で、`R` と `C` を使った番地を見てみましょう。合計の式は、C8 のセルに書きます。

```sheet 3
| 絵 | 料理 | 時間 |
| （絵） | ごはん | 60分 |
| （絵） | 豆腐の味噌汁 | 15分 |
| （絵） | 焼き鮭 | 20分 |
| （絵） | 菜の花のおひたし | 10分 |
| | 合計 | ここに式を書く |
```

C8 のセルに書いた式の中では、次のセルを指します。

| 書いたもの | 意味 | 指すセル |
|---|---|---|
| `R4C` | 4行目の、同じ列 | C4（ごはんの時間） |
| `R[-1]C` | 1つ上の行の、同じ列 | C7（菜の花のおひたしの時間） |

## 合計の式を書き換える {#step2}

足したいのは、1品目から、最後の料理までの時間です。1品目の時間は `R4C`、最後の料理の時間は `R[-1]C` と書けます。`C4:C6` と同じように、この2つを `:` でつなぐと、合計の式は次のようになります。

```text
=SUM(R4C:R[-1]C)
```

この式を、合計のセルに書きます。`R` と `C` を使って式を書くときは、`type` を `formula-r1c1` にします。

```xml
<tr class="h-24">
  <td></td>
  <td>合計</td>
  <td type="formula" format='0"分"'>=SUM(C4:C6)</td> // [!code --]
  <td type="formula-r1c1" format='0"分"'>=SUM(R4C:R[-1]C)</td> // [!code ++]
</tr>
```

ブックを作ってみると、合計が 105分になりました。菜の花のおひたしも、数えられています。

料理の数が変わると、合計のセルの番地も変わります。`R[-1]C` は合計のセルの1つ上なので、いつも最後の料理を指します。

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
    <table address="A3" class="align-middle border">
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
    <table address="A+2" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>料理を作る順番</th>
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
