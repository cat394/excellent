---
outline: 2
---

# 5. シフトを組む

**初心者編 ●●●●●○○** ・ 中級者編 ○○○○ ・ 上級者編 ○○○

バイトの予定表を作ります。働く時間を ▼ から選ぶと、給料と、その日の人数が計算されます。

| 名前 | 2/1(月) | 2/2(火) | 2/3(水) | 2/4(木) | 2/5(金) | 2/6(土) | 2/7(日) | 時給 | 時間 | 給料 |
|---|---|---|---|---|---|---|---|---|---|---|
| ひなた | 4 | | 定休日 | | 4 | | | 1,100円 | 8 | 8,800円 |
| みなと | | 6 | 定休日 | | | 8 | | 1,150円 | 14 | 16,100円 |
| **人数** | **1** | **1** | **0** | **0** | **1** | **1** | **0** | **合計** | **22** | **24,900円** |

（水曜は、文字ではなく灰色の背景で表します。）

## 段階1: 日付を並べる {#step1}

見出しに、1週間分の日付を並べます。「2/1(月)」のように、曜日も出しましょう。

```xml
<th type="date" format="m/d([$-411]aaa)">2027-02-01</th>
```

- `type="date"` は、「日付」という意味です。
- `format` は、2章の「円」と同じで、見せ方を決めます。`m/d` が月と日、`aaa` が曜日です。`[$-411]` は、曜日を日本語で出す印です。

`</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <column address="B:H" width="10"/>
    </head>
    <cell address="A1" colspan="8" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　シフト表</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>名前</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-01</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-02</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-03</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-04</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-05</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-06</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-07</th>
      </tr>
      <tr class="h-24">
        <td>ひなた</td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
      </tr>
      <tr class="h-24">
        <td>みなと</td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
      </tr>
    </table>
  </sheet>
```

「シフト」シートが増えて、「2/1(月)」から「2/7(日)」までが並びます。名前の右は、まだ空です。

## 段階2: シフトを入れる {#step2}

### まず、知っているやり方で

できたブックの空のセルに、`4` や `6` を入れてみてください。入れたら、Ctrl+Shift+R で作り直します。

### 困ったこと

**入れたシフトが、全部消えました。** ブックは毎回、XML に書いたとおりに、新しく作られるからです。Excel で手で入れたものは、XML に書かれていないので残りません。

### 解決: 決まっているシフトは XML に書く

もう決まっているシフトは、`<td>` の中に書いておきます。

```xml
<td class="text-center">4</td>
```

ひなたは月曜と金曜に4時間、みなとは火曜に6時間、土曜に8時間です。「シフト」シートを、次のコードに置き換えます。

```xml {20,24,31,35}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <column address="B:H" width="10"/>
    </head>
    <cell address="A1" colspan="8" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　シフト表</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>名前</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-01</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-02</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-03</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-04</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-05</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-06</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-07</th>
      </tr>
      <tr class="h-24">
        <td>ひなた</td>
        <td class="text-center">4</td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center">4</td>
        <td class="text-center"></td>
        <td class="text-center"></td>
      </tr>
      <tr class="h-24">
        <td>みなと</td>
        <td class="text-center"></td>
        <td class="text-center">6</td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center"></td>
        <td class="text-center">8</td>
        <td class="text-center"></td>
      </tr>
    </table>
  </sheet>
```

今度は、作り直しても消えません。

## 段階3: 入力の間違いを防ぐ {#step3}

### 困ったこと

シフト表は、ほかの人も入力します。空のセルに「4時間」と入れてみてください。そのまま入ってしまいます。これは数ではなく文字なので、後で給料を計算するときに、数えてもらえません。`40` と打ち間違えても、気付けません。

### 解決: 選べる値を決めておく

いちばん上の `<book>` のすぐ下に、次のコードを足します。シートの中ではなく、ブックの `<head>` に書くと、ブック全体で使える決まりになります。

```xml
<head>
  <rule name="hours" type="list">
    <option>4</option>
    <option>6</option>
    <option>8</option>
  </rule>
</head>
```

これは、「4、6、8 のどれかを選ぶ」という決まりに、`hours` という名前を付けたものです。まだ、どのセルにも効いていません。

使いたいセルに、`rule="hours"` と書きます。ひなたの 2/1 のセルに付けてみましょう。

```xml
<td class="text-center" rule="hours">4</td>
```

そのセルを選ぶと ▼ が出て、4、6、8 から選べるようになりました。「4時間」や 40 は入りません。Excel の「データの入力規則」と同じものです。

残りの時間のセルにも、同じものを付けます。14個もあるので、「シフト」シートを次のコードに置き換えてください。

::: details 「シフト」シートのコード
```xml {20-26,30-36}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <column address="B:H" width="10"/>
    </head>
    <cell address="A1" colspan="8" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　シフト表</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>名前</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-01</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-02</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-03</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-04</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-05</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-06</th>
        <th type="date" format="m/d([$-411]aaa)">2027-02-07</th>
      </tr>
      <tr class="h-24">
        <td>ひなた</td>
        <td class="text-center" rule="hours">4</td>
        <td class="text-center" rule="hours"></td>
        <td class="text-center" rule="hours"></td>
        <td class="text-center" rule="hours"></td>
        <td class="text-center" rule="hours">4</td>
        <td class="text-center" rule="hours"></td>
        <td class="text-center" rule="hours"></td>
      </tr>
      <tr class="h-24">
        <td>みなと</td>
        <td class="text-center" rule="hours"></td>
        <td class="text-center" rule="hours">6</td>
        <td class="text-center" rule="hours"></td>
        <td class="text-center" rule="hours"></td>
        <td class="text-center" rule="hours"></td>
        <td class="text-center" rule="hours">8</td>
        <td class="text-center" rule="hours"></td>
      </tr>
    </table>
  </sheet>
```
:::

## 段階4: 働く日と定休日を、色で見せる {#step4}

### まず、知っているやり方で

できたブックで、ひなたの 2/1 のセルを、Excel でピンク色に塗ってみてください。

### 困ったこと

そのセルを Delete キーで消して、休みに変えます。**休みになったのに、ピンク色が残っています。** シフトを変えるたびに、塗り直すことになります。

### 解決: 色を付ける条件を決めておく

色を直接塗らずに、「1以上の数が入っていたら、ピンク色にする」と決めておきます。ブックの `<head>` の、`</head>` のすぐ上に、次のコードを足します。

```xml
<condition name="working">
  <highlight min="1" class="bg-[#FAD4D8]" />
</condition>
```

使い方は `<rule>` と同じです。ひなたの 2/1 のセルに、`condition="working"` を足します。

```xml
<td class="text-center" rule="hours" condition="working">4</td>
```

ピンク色になりました。今度は、そのセルを消すと、**色も一緒に消えます。** Excel の「条件付き書式」と同じものです。

### 定休日を灰色にする

水曜は定休日なので、灰色にしましょう。`working` に、1行足します。

```xml {2}
<condition name="working">
  <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" />
  <highlight min="1" class="bg-[#FAD4D8]" />
</condition>
```

- `R3C` は、「3行目の、同じ列」です。3行目には、日付が並んでいます。
- `WEEKDAY` は、日付の曜日を番号で返します。日曜が 1、月曜が 2 なので、水曜は 4 です。

つまり、「上の日付が水曜なら、灰色にする」という意味です。`<highlight>` は、上に書いたものが優先されます。

日付の見出しも、水曜だけ灰色にします。見出しにはピンク色が要らないので、灰色だけの条件を、`working` のすぐ上に足します。

```xml
<condition name="closed">
  <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" />
</condition>
```

日付の見出しには `condition="closed"` を、時間のセルには `condition="working"` を付けます。「シフト」シートを、次のコードに置き換えてください。

::: details 「シフト」シートのコード
```xml {10-16,20-26,30-36}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <column address="B:H" width="10"/>
    </head>
    <cell address="A1" colspan="8" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　シフト表</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>名前</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-01</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-02</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-03</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-04</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-05</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-06</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-07</th>
      </tr>
      <tr class="h-24">
        <td>ひなた</td>
        <td class="text-center" rule="hours" condition="working">4</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">4</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
      </tr>
      <tr class="h-24">
        <td>みなと</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">6</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">8</td>
        <td class="text-center" rule="hours" condition="working"></td>
      </tr>
    </table>
  </sheet>
```
:::

働く日はピンク色に、水曜の列は上から下まで灰色になりました。

## 段階5: 給料と人数を計算する {#step5}

4章で覚えた、自分のセルから見た場所の式を使います。

### 1人分の給料を出す

まず、シートの `<head>` に、足す3つの列の幅を書きます。

```xml
<column address="I" width="11"/>
<column address="J" width="10"/>
<column address="K" width="12"/>
```

次に、日付の見出しのすぐ下に、3つの見出しを足します。

```xml
<th>時給</th><th>時間</th><th>給料</th>
```

最後に、ひなたの行の `</tr>` のすぐ上に、3つのセルを足します。

```xml
<td format='#,##0"円"'>1100</td>
<td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td>
<td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
```

- 時間は、`RC2`（同じ行の、2列目）から `RC[-2]`（同じ行の、2つ左）までの合計です。2列目が月曜、時間の2つ左が日曜です。1つ左は時給なので、足しません。
- 給料は、2つ左の時給 × 1つ左の時間です。

ひなたの給料は、8,800円になりました。みなとの行にも、同じ3つのセルを足します。違うのは、時給の `1150` だけです。

### その日の人数を出す

いちばん下に、人数と合計の行を足します。`</table>` のすぐ上に書きます。

```xml
<tr class="font-bold h-28 bg-[#EAD7BF]">
  <td>人数</td>
  <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td>
  <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td>
  <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td>
  <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td>
  <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td>
  <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td>
  <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td>
  <td class="text-right">合計</td>
  <td type="formula-r1c1" class="text-center">=SUM(R4C:R[-1]C)</td>
  <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
</tr>
```

`COUNT` は、数の入ったセルを数えます。範囲は、売上の合計と同じ「4行目から、1つ上まで」です。

### 誰もいない日を赤くする

2/4(木) と 2/7(日) の人数が、0 になっています。見落とすと大変なので、赤くしましょう。段階4と同じように、ブックの `<head>` の、`</head>` のすぐ上に条件を足します。

```xml
<condition name="nobody">
  <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" />
  <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
</condition>
```

`match="0"` は、「値が 0 なら」という意味です。定休日も人数は 0 ですが、灰色を先に書いているので、赤くなりません。

7つの人数のセルに、`condition="nobody"` を足します。

```xml
<td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
```

2/4 と 2/7 だけが赤くなりました。空のセルでシフトを選ぶと、赤が消えて、給料も増えます。

::: details 「シフト」シートのここまでのコード
```xml {5-7,20,31-33,44-59}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <column address="B:H" width="10"/>
      <column address="I" width="11"/>
      <column address="J" width="10"/>
      <column address="K" width="12"/>
    </head>
    <cell address="A1" colspan="8" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　シフト表</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>名前</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-01</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-02</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-03</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-04</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-05</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-06</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-07</th>
        <th>時給</th><th>時間</th><th>給料</th>
      </tr>
      <tr class="h-24">
        <td>ひなた</td>
        <td class="text-center" rule="hours" condition="working">4</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">4</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td format='#,##0"円"'>1100</td>
        <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      <tr class="h-24">
        <td>みなと</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">6</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">8</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td format='#,##0"円"'>1150</td>
        <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      <tr class="font-bold h-28 bg-[#EAD7BF]">
        <td>人数</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td class="text-right">合計</td>
        <td type="formula-r1c1" class="text-center">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
```
:::

## 段階6: 給料を隠して印刷する {#step6}

### まず、知っているやり方で

シフト表を店の壁に貼りましょう。「シフト」シートで Ctrl+P を押すと、印刷プレビューが出ます。

### 困ったこと

**全員の時給と給料が、丸見えです。** 印刷の前に列を隠しておく方法もありますが、一度でも忘れたら大変です。

### 解決: 印刷する範囲を決めておく

「シフト」シートの `<head>` の、`</head>` のすぐ上に、次の行を足します。

```xml
<print area="A1:H5" />
```

`area` は、印刷する範囲です。H 列が日曜、5行目がみなとの行です。

作り直して Ctrl+P を押すと、名前と日付の表だけになり、時給と給料が消えました。

紙にきれいに収まるように、向きなども決めます。さっきの行を、次のコードに置き換えます。

```xml
<print area="A1:H5" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
  <footer>
    <center>変更したいときは、オーナーに声をかけてください</center>
  </footer>
</print>
```

| 書いたもの | 意味 |
|---|---|
| `orientation="landscape"` / `paper="a4"` | 横向き / A4 |
| `fit-width="1"` | 横を1ページに収める |
| `center="horizontal"` | 紙の横の中央に置く |
| `<footer>` | 紙の下に出す文字 |

> [!WARNING]
> 隠れるのは、印刷のときだけです。ブックをそのまま渡すと、給料も見えます。

**シフト表のできあがりです。** 次は、売上とバイト代から[利益を出します](/guide/06-cafe-profit)。

## この章はここまで {#done}

| 困ったこと | 解決した書き方 |
|---|---|
| 手で入れたものが、作り直すと消える | XML に書く |
| 数ではない文字が入る | `<rule>` |
| 値を変えても、色が残る | `<condition>` |
| 見せたくない列まで印刷される | `<print area>` |

## ここまでのコード {#full}

::: details カフェ.xml の全体（5章まで）
```xml
<!-- カフェ.xml -->
<book>
  <head>
    <rule name="hours" type="list">
      <option>4</option>
      <option>6</option>
      <option>8</option>
    </rule>
    <condition name="closed">
      <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" />
    </condition>
    <condition name="working">
      <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" />
      <highlight min="1" class="bg-[#FAD4D8]" />
    </condition>
    <condition name="nobody">
      <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" />
      <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
    </condition>
  </head>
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
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <column address="B:H" width="10"/>
      <column address="I" width="11"/>
      <column address="J" width="10"/>
      <column address="K" width="12"/>
      <print area="A1:H5" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>変更したいときは、オーナーに声をかけてください</center>
        </footer>
      </print>
    </head>
    <cell address="A1" colspan="8" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　シフト表</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>名前</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-01</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-02</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-03</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-04</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-05</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-06</th>
        <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-07</th>
        <th>時給</th><th>時間</th><th>給料</th>
      </tr>
      <tr class="h-24">
        <td>ひなた</td>
        <td class="text-center" rule="hours" condition="working">4</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">4</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td format='#,##0"円"'>1100</td>
        <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      <tr class="h-24">
        <td>みなと</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">6</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td class="text-center" rule="hours" condition="working">8</td>
        <td class="text-center" rule="hours" condition="working"></td>
        <td format='#,##0"円"'>1150</td>
        <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      <tr class="font-bold h-28 bg-[#EAD7BF]">
        <td>人数</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        <td class="text-right">合計</td>
        <td type="formula-r1c1" class="text-center">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
