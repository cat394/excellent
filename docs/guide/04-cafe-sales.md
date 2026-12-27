---
outline: 2
---

# 4. 売上を計算する

**初心者編 ●●●●○○○** ・ 中級者編 ○○○○ ・ 上級者編 ○○○

今週どの商品がいくつ売れて、いくらもうかったのかを、2枚目のシートにまとめます。

| | A | B | C | D | E | F | G |
|---|---|---|---|---|---|---|---|
| **3** | **商品** | **値段** | **原価** | **売れた数** | **売上** | **材料費** | **もうけ** |
| **4** | カフェラテ | 450円 | 120円 | 80 | 36,000円 | 9,600円 | 26,400円 |
| **5** | ホットココア | 480円 | 140円 | 45 | 21,600円 | 6,300円 | 15,300円 |
| **6** | | | | **合計** | **57,600円** | **15,900円** | **41,700円** |

「原価」は、1つ作るのにかかる材料のお金です。

## 売上シートを足す {#step1}

`<sheet>` をもう1つ書くと、シートが増えます。`カフェ.xml` のいちばん下にある `</book>` のすぐ上にに足します。

コードが長くなってきたので、ここからは、変わる所と、その前後だけを見せます。

- 緑の行（＋）は足す行、赤い行（−）は消す行、色のない行はそのまま残す行です。
- `<!-- … -->` は、変わらない行を省いた印です。書き写さなくてかまいません。
- 迷ったら、章の最後の「ここまでのコード」と見比べてください。

```xml
    </table>
  </sheet>
  <sheet name="売上"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="24"/> // [!code ++]
      <column address="B:G" width="12"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">今週の売上</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#D7BFA6]"> // [!code ++]
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"> // [!code ++]
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th> // [!code ++]
      </tr> // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td>カフェラテ</td> // [!code ++]
        <td format='#,##0"円"'>450</td> // [!code ++]
        <td format='#,##0"円"'>120</td> // [!code ++]
        <td class="text-center">80</td> // [!code ++]
        <td></td> // [!code ++]
        <td></td> // [!code ++]
        <td></td> // [!code ++]
      </tr> // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td>ホットココア</td> // [!code ++]
        <td format='#,##0"円"'>480</td> // [!code ++]
        <td format='#,##0"円"'>140</td> // [!code ++]
        <td class="text-center">45</td> // [!code ++]
        <td></td> // [!code ++]
        <td></td> // [!code ++]
        <td></td> // [!code ++]
      </tr> // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

作ってみると、「メニュー」の隣に「売上」シートができます。右の3列には、これから式を入れます。

使っているのは、2章と3章で覚えた書き方です。1つだけ新しいのは `<column address="B:G" …>` で、B 列から G 列までの幅をまとめて決めています。

## 売上を計算する {#step2}

カフェラテの売上は、値段 × 売れた数です。Excel なら `=B4*D4` と書くところですが、ここでは「自分のセルから見て、どこにあるか」で書いてみます。空の `<td></td>` の1つ目を消して、式のセルに変えてください。

```xml
<sheet name="売上">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="h-24">
      <td>カフェラテ</td>
      <td format='#,##0"円"'>450</td>
      <td format='#,##0"円"'>120</td>
      <td class="text-center">80</td>
      <td></td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td> // [!code ++]
      <td></td>
```

- `RC[-3]` は、「同じ行の、3つ左」です。売上の列から見ると、値段があります。
- `RC[-1]` は、「同じ行の、1つ左」です。売れた数があります。

この書き方をするときは、`type` を `formula-r1c1` にします。

`=B4*D4` だと、ホットココアは `=B5*D5`、その次は `=B6*D6` と、行ごとに書き分けることになります。「3つ左 × 1つ左」なら、どの商品にも同じ式が使えます。ホットココアにも、まったく同じ行を入れてください。

```xml
<sheet name="売上">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="h-24">
      <td>ホットココア</td>
      <td format='#,##0"円"'>480</td>
      <td format='#,##0"円"'>140</td>
      <td class="text-center">45</td>
      <td></td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td> // [!code ++]
      <td></td>
```

材料費ともうけも、同じように書けます。

| 計算したいこと | 式 | 意味 |
|---|---|---|
| 材料費 ＝ 原価 × 売れた数 | `=RC[-3]*RC[-2]` | 3つ左 × 2つ左 |
| もうけ ＝ 売上 − 材料費 | `=RC[-2]-RC[-1]` | 2つ左 − 1つ左 |

残りの `<td></td>` を、この2つの式に変えます。

```xml
<sheet name="売上">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="h-24">
      <td>カフェラテ</td>
      <td format='#,##0"円"'>450</td>
      <td format='#,##0"円"'>120</td>
      <td class="text-center">80</td>
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
      <td></td> // [!code --]
      <td></td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td> // [!code ++]
    </tr>
    <tr class="h-24">
      <td>ホットココア</td>
      <td format='#,##0"円"'>480</td>
      <td format='#,##0"円"'>140</td>
      <td class="text-center">45</td>
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
      <td></td> // [!code --]
      <td></td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td> // [!code ++]
    </tr>
```

できたブックで「売れた数」を書き換えてみてください。売上も、もうけも変わります。

## 合計を出す {#step3}

いちばん下に、合計の行を足します。商品は4行目から始まって、合計の1つ上で終わるので、それをそのまま式にします。

```xml
<td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
```

- `R4C` は、「4行目の、同じ列」です。
- `R[-1]C` は、「1つ上の、同じ列」です。

`[ ]` の付かない数は行や列の番号そのもの、`[ ]` の付いた数は自分から見た場所です。

売上、材料費、もうけの合計は、どれもこの同じ式で出せます。ホットココアの行と `</table>` の間に、合計の行を足しましょう。

```xml
<sheet name="売上">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
    </tr>
    <tr class="font-bold h-28 bg-[#EAD7BF]"> // [!code ++]
      <td colspan="4" class="text-right">合計</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code ++]
    </tr> // [!code ++]
  </table>
```

### 遊んでみる

ホットココアの下に、新しい商品を足してみてください。式は、上の商品からそのまま写せます。

```xml
<sheet name="売上">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
    </tr>
    <tr class="h-24"> // [!code ++]
      <td>レモンスカッシュ</td> // [!code ++]
      <td format='#,##0"円"'>500</td> // [!code ++]
      <td format='#,##0"円"'>100</td> // [!code ++]
      <td class="text-center">20</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td> // [!code ++]
    </tr> // [!code ++]
    <tr class="font-bold h-28 bg-[#EAD7BF]">
```

合計の行は1つ下がりますが、「4行目から1つ上まで」なので、直さなくても 67,600円と出ます。遊び終わったら、足した緑の行は消しておきます。

次は、店で働くバイトの[シフトを組みます](/guide/05-cafe-shift)。

## ここまでのコード {#full}

::: details カフェ.xml の全体（4章まで）
```xml
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">今週の売上</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      <tr class="h-24">
        <td>カフェラテ</td>
        <td format='#,##0"円"'>450</td>
        <td format='#,##0"円"'>120</td>
        <td class="text-center">80</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      <tr class="h-24">
        <td>ホットココア</td>
        <td format='#,##0"円"'>480</td>
        <td format='#,##0"円"'>140</td>
        <td class="text-center">45</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      <tr class="font-bold h-28 bg-[#EAD7BF]">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
