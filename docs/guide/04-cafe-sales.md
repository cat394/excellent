---
outline: 2
---

# 4. 売上を計算する

**初心者編 ●●●●○○○** ・ 中級者編 ○○○○ ・ 上級者編 ○○○

メニューの商品が今週いくつ売れて、いくらもうかったのかを計算します。

| | A | B | C | D | E | F | G |
|---|---|---|---|---|---|---|---|
| **3** | **商品** | **値段** | **原価** | **売れた数** | **売上** | **材料費** | **もうけ** |
| **4** | カフェラテ | 450円 | 120円 | 80 | 36,000円 | 9,600円 | 26,400円 |
| **5** | ホットココア | 480円 | 140円 | 45 | 21,600円 | 6,300円 | 15,300円 |
| **6** | | | | **合計** | **57,600円** | **15,900円** | **41,700円** |

「原価」は、1つ作るのにかかる材料のお金です。

## 段階1: シートを増やす {#step1}

売上は、メニューとは別のシートに書きます。`<sheet>` をもう1つ書くと、シートが増えます。

`カフェ.xml` のいちばん下にある `</book>` のすぐ上に、次のコードを貼り付けます。使っているのは、2章と3章で覚えた書き方だけです。

```xml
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
        <td></td>
        <td></td>
        <td></td>
      </tr>
      <tr class="h-24">
        <td>ホットココア</td>
        <td format='#,##0"円"'>480</td>
        <td format='#,##0"円"'>140</td>
        <td class="text-center">45</td>
        <td></td>
        <td></td>
        <td></td>
      </tr>
    </table>
  </sheet>
```

作ってみると、「売上」シートが増えます。右の3列は、まだ空です。

`<column address="B:G" width="12"/>` の `B:G` は、「B 列から G 列まで」という意味です。同じ幅の列を、1行で決められます。

## 段階2: 売上を計算する {#step2}

### まず、知っているやり方で

カフェラテの売上は、値段 × 売れた数なので、`=B4*D4` です。2章と同じように、`type="formula"` で書きます。1つ目の `<td></td>` を、次の行に置き換えます。

```xml
<td type="formula" format='#,##0"円"'>=B4*D4</td>
```

ホットココアは5行目なので、`=B5*D5` です。

```xml
<td type="formula" format='#,##0"円"'>=B5*D5</td>
```

36,000円と 21,600円。正しく出ました。

### 困ったこと

カフェラテの**上**に、本日のコーヒーを足してみます。

```xml
<tr class="h-24">
  <td>本日のコーヒー</td>
  <td format='#,##0"円"'>400</td>
  <td format='#,##0"円"'>80</td>
  <td class="text-center">60</td>
  <td type="formula" format='#,##0"円"'>=B4*D4</td>
  <td></td>
  <td></td>
</tr>
```

**カフェラテの売上が 24,000円に、ホットココアの売上が 36,000円に変わりました。** どちらも、1つ上の商品の売上です。

カフェラテは5行目に下がったのに、式は `=B4*D4` のままだからです。`B4` のような番地は、行が動いてもついてきません。

### 解決: 自分のセルから見た場所で書く

「B4」ではなく「自分の3つ左」と書けば、行が動いても、いつも自分の行を見ます。それには、`type="formula-r1c1"` を使います。3つの商品の売上のセルを、全部この行に置き換えます。

```xml
<td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
```

- `RC[-3]` は、「同じ行の、3つ左」です。売上から見ると、値段があります。
- `RC[-1]` は、「同じ行の、1つ左」です。売れた数があります。

今度は、本日のコーヒーが 24,000円、カフェラテが 36,000円、ホットココアが 21,600円になりました。**どの行にも、まったく同じ式を書けます。**

### 材料費ともうけも計算する

残りの2つの `<td></td>` も、同じように書けます。

| 計算したいこと | 式 | 意味 |
|---|---|---|
| 材料費 ＝ 原価 × 売れた数 | `=RC[-3]*RC[-2]` | 3つ左 × 2つ左 |
| もうけ ＝ 売上 − 材料費 | `=RC[-2]-RC[-1]` | 2つ左 − 1つ左 |

足した本日のコーヒーは、消しておきます。「売上」シートのここまでのコードは、次のようになります。

```xml {16-18,25-27}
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
    </table>
  </sheet>
```

### 遊んでみる

できたブックで、「売れた数」を書き換えてみてください。売上も、もうけも変わります。

## 段階3: 合計を出す {#step3}

### まず、知っているやり方で

売上は E4 と E5 にあるので、合計は `=SUM(E4:E5)` です。`</table>` のすぐ上に、合計の行を足します。

```xml
<tr class="font-bold h-28 bg-[#EAD7BF]">
  <td colspan="4" class="text-right">合計</td>
  <td type="formula" format='#,##0"円"'>=SUM(E4:E5)</td>
</tr>
```

57,600円。正しく出ました。

### 困ったこと

もう一度、カフェラテの上に、本日のコーヒーを足してみます。

```xml
<tr class="h-24">
  <td>本日のコーヒー</td>
  <td format='#,##0"円"'>400</td>
  <td format='#,##0"円"'>80</td>
  <td class="text-center">60</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
</tr>
```

合計は 81,600円になるはずなのに、**60,000円と出ます。** 商品は3つに増えたのに、足しているのは E4 と E5 だけだからです。ホットココアが、合計から抜けています。エラーも出ないので、気付きにくい間違いです。

### 解決: 「1つ上まで」と書く

商品は、いつも4行目から始まって、合計の1つ上で終わります。それを、そのまま式にします。

```xml
<td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
```

- `R4C` は、「4行目の、同じ列」です。
- `R[-1]C` は、「1つ上の、同じ列」です。

`[ ]` のない `4` は、シートの行の番号です。`[ ]` の付いた `[-1]` は、自分から見た場所です。

合計が 81,600円になりました。**商品を何行足しても、式は直しません。**

「同じ列」を足すので、材料費ともうけの合計にも、同じ式を使えます。本日のコーヒーを消して、合計の行を次のようにします。

```xml {29-34}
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
```

**売上シートのできあがりです。** 次は、店で働くバイトの[シフトを組みます](/guide/05-cafe-shift)。

## この章はここまで {#done}

| 困ったこと | 解決した書き方 |
|---|---|
| シートを増やしたい | `<sheet>` をもう1つ書く |
| 行を足すと、式が別の行を見る | `formula-r1c1` の `RC[-3]` |
| 行を足すと、合計から抜ける | `=SUM(R4C:R[-1]C)` |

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
