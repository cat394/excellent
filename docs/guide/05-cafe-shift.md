---
outline: 2
---

# 5. シフトを組む

**初心者編 ●●●●●○○** ・ 中級者編 ○○○○ ・ 上級者編 ○○○

今週のシフト表を作ります。ひなたは月曜と金曜に4時間ずつ、みなとは火曜に6時間、土曜に8時間働きます。水曜は、店の定休日です。

| 名前 | 2/1(月) | 2/2(火) | 2/3(水) | 2/4(木) | 2/5(金) | 2/6(土) | 2/7(日) | 時給 | 時間 | 給料 |
|---|---|---|---|---|---|---|---|---|---|---|
| ひなた | 4 | | | | 4 | | | 1,100円 | 8 | 8,800円 |
| みなと | | 6 | | | | 8 | | 1,150円 | 14 | 16,100円 |
| **人数** | **1** | **1** | **0** | **0** | **1** | **1** | **0** | **合計** | **22** | **24,900円** |

## 表を作る {#step1}

横に日付、縦に名前を並べた表を作ります。`</book>` のすぐ上に、緑の行を貼り付けてください。

```xml
    </table>
  </sheet>
  <sheet name="シフト"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="14"/> // [!code ++]
      <column address="B:H" width="10"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="8" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　シフト表</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#D7BFA6]"> // [!code ++]
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"> // [!code ++]
        <th>名前</th> // [!code ++]
        <th type="date" format="m/d([$-411]aaa)">2027-02-01</th> // [!code ++]
        <th type="date" format="m/d([$-411]aaa)">2027-02-02</th> // [!code ++]
        <th type="date" format="m/d([$-411]aaa)">2027-02-03</th> // [!code ++]
        <th type="date" format="m/d([$-411]aaa)">2027-02-04</th> // [!code ++]
        <th type="date" format="m/d([$-411]aaa)">2027-02-05</th> // [!code ++]
        <th type="date" format="m/d([$-411]aaa)">2027-02-06</th> // [!code ++]
        <th type="date" format="m/d([$-411]aaa)">2027-02-07</th> // [!code ++]
      </tr> // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td>ひなた</td> // [!code ++]
        <td class="text-center">4</td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
        <td class="text-center">4</td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
      </tr> // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td>みなと</td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
        <td class="text-center">6</td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
        <td class="text-center">8</td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
      </tr> // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

3枚目に「シフト」シートができました。

日付の見出しを、1つ見てみましょう。

```xml
<th type="date" format="m/d([$-411]aaa)">2027-02-01</th>
```

`type="date"` は、「日付」という意味です。`format` は、2章の「円」と同じで、見せ方を決めます。`m/d` が月と日、`aaa` が曜日なので、「2/1(月)」と出ます。`[$-411]` は、曜日を日本語で出す印です。

その下には、働く時間を書いています。休みの日は、空の `<td>` です。

## 時間を選べるようにする {#step2}

働く時間は、4時間、6時間、8時間のどれかです。セルを選んだら、▼ から選べるようにしましょう。

まず、選べる時間を決めます。いちばん上の `<book>` のすぐ下に、`<head>` を足します。

```xml
<!-- カフェ.xml -->
<book>
  <head> // [!code ++]
    <rule name="hours" type="list"> // [!code ++]
      <option>4</option> // [!code ++]
      <option>6</option> // [!code ++]
      <option>8</option> // [!code ++]
    </rule> // [!code ++]
  </head> // [!code ++]
  <sheet name="メニュー">
```

「4、6、8 から選ぶ」という決まりに、`hours` という名前を付けました。シートの中ではなく、ブックの `<head>` に書くと、どのシートからでも使えます。

次に、使いたいセルに `rule="hours"` と書きます。

```xml
<td class="text-center" rule="hours">4</td>
```

時間のセルは全部で14個あります。1つずつ直す代わりに、「シフト」シートを丸ごと入れ替えましょう。`<sheet name="シフト">` から、その `</sheet>` までを全部消して、次のコードを貼り付けてください。右上のボタンでコピーすると、赤い行は入りません。

::: details 「シフト」シートのコード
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
      <td class="text-center">4</td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center">4</td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center" rule="hours">4</td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
      <td class="text-center" rule="hours">4</td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
    </tr>
    <tr class="h-24">
      <td>みなと</td>
      <td class="text-center"></td> // [!code --]
      <td class="text-center">6</td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center">8</td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code ++]
      <td class="text-center" rule="hours">6</td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
      <td class="text-center" rule="hours">8</td> // [!code ++]
      <td class="text-center" rule="hours"></td> // [!code ++]
    </tr>
  </table>
</sheet>
```
:::

時間のセルを選ぶと、右に ▼ が出ます。4、6、8 のほかは入りません。Excel の「データの入力規則」と同じものです。

## 働く日に色を付ける {#step3}

時間が入っている日を、ピンク色にします。使うのは、Excel の「条件付き書式」と同じ `<condition>` です。ブックの `<head>` の、`</rule>` と `</head>` の間に足します。

```xml
<head>
  <!-- … -->
    <option>8</option>
  </rule>
  <condition name="working"> // [!code ++]
    <highlight min="1" class="bg-[#FAD4D8]" /> // [!code ++]
  </condition> // [!code ++]
</head>
```

`min="1"` は、「1以上なら」という意味です。時間のセルに `condition="working"` と書くと、時間が入っているときだけピンク色になります。

```xml
<td class="text-center" rule="hours" condition="working">4</td>
```

水曜は定休日なので、列ごと灰色にしましょう。`working` に、もう1つ条件を足します。

```xml
<head>
  <!-- … -->
  </rule>
  <condition name="working">
    <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" /> // [!code ++]
    <highlight min="1" class="bg-[#FAD4D8]" />
```

条件には、式も書けます。`R3C` は「3行目の、同じ列」なので、そこには日付があります。`WEEKDAY` は曜日を番号で返す Excel の関数で、日曜が 1、水曜は 4 です。つまり、「この列の日付が水曜なら」という意味です。

`<highlight>` は、上に書いたものが優先されます。

日付の見出しも、水曜だけ灰色にします。こちらはピンク色が要らないので、灰色だけの条件を別に作ります。

```xml
<head>
  <!-- … -->
    <option>8</option>
  </rule>
  <condition name="closed"> // [!code ++]
    <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" /> // [!code ++]
  </condition> // [!code ++]
  <condition name="working">
```

見出しに `condition="closed"`、時間のセルに `condition="working"` を付けます。さっきと同じように、「シフト」シートを丸ごと、次のコードに入れ替えてください。

::: details 「シフト」シートのコード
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
      <th type="date" format="m/d([$-411]aaa)">2027-02-01</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)">2027-02-02</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)">2027-02-03</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)">2027-02-04</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)">2027-02-05</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)">2027-02-06</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)">2027-02-07</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-01</th> // [!code ++]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-02</th> // [!code ++]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-03</th> // [!code ++]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-04</th> // [!code ++]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-05</th> // [!code ++]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-06</th> // [!code ++]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-07</th> // [!code ++]
    </tr>
    <tr class="h-24">
      <td>ひなた</td>
      <td class="text-center" rule="hours">4</td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours">4</td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working">4</td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
      <td class="text-center" rule="hours" condition="working">4</td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
    </tr>
    <tr class="h-24">
      <td>みなと</td>
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours">6</td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours">8</td> // [!code --]
      <td class="text-center" rule="hours"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
      <td class="text-center" rule="hours" condition="working">6</td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
      <td class="text-center" rule="hours" condition="working">8</td> // [!code ++]
      <td class="text-center" rule="hours" condition="working"></td> // [!code ++]
    </tr>
  </table>
</sheet>
```
:::

できたブックで、シフトを選んだり、Delete キーで消したりしてみてください。色も一緒に付いたり消えたりします。

## 給料を計算する {#step4}

表の右に、時給、時間、給料の3つの列を足します。

まず、「シフト」シートの `<head>` に、足す列の幅を書きます。

```xml
<sheet name="シフト">
  <head>
    <column address="A" width="14"/>
    <column address="B:H" width="10"/>
    <column address="I" width="11"/> // [!code ++]
    <column address="J" width="10"/> // [!code ++]
    <column address="K" width="12"/> // [!code ++]
  </head>
```

日付の見出しの後ろに、見出しを足します。

```xml
<sheet name="シフト">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
      <!-- … -->
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-06</th>
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-07</th>
      <th>時給</th><th>時間</th><th>給料</th> // [!code ++]
    </tr>
```

ひなたの行の最後に、3つのセルを足します。

```xml
<sheet name="シフト">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="h-24">
      <td>ひなた</td>
      <td class="text-center" rule="hours" condition="working">4</td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td class="text-center" rule="hours" condition="working">4</td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td format='#,##0"円"'>1100</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td> // [!code ++]
    </tr>
```

- 時間は、`RC2`（同じ行の、2列目）から `RC[-2]`（同じ行の、2つ左）までの合計です。月曜から日曜までを足しています。
- 給料は、2つ左の時給 × 1つ左の時間です。

みなとの行にも、同じように足します。違うのは、時給の `1150` だけです。

```xml
<sheet name="シフト">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="h-24">
      <td>みなと</td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td class="text-center" rule="hours" condition="working">6</td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td class="text-center" rule="hours" condition="working">8</td>
      <td class="text-center" rule="hours" condition="working"></td>
      <td format='#,##0"円"'>1150</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td> // [!code ++]
    </tr>
```

## その日の人数を数える {#step5}

表のいちばん下、みなとの行と `</table>` の間に、人数の行を足します。

```xml
<sheet name="シフト">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
    </tr>
    <tr class="font-bold h-28 bg-[#EAD7BF]"> // [!code ++]
      <td>人数</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td class="text-right">合計</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=SUM(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code ++]
    </tr> // [!code ++]
  </table>
```

`COUNT` は、数の入ったセルを数える Excel の関数です。範囲は、売上の合計と同じ「4行目から、1つ上まで」です。

営業日なのに誰もいない日は、赤くして目立たせましょう。ブックの `<head>` に、条件を足します。

```xml
<head>
  <!-- … -->
    <highlight min="1" class="bg-[#FAD4D8]" />
  </condition>
  <condition name="nobody"> // [!code ++]
    <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" /> // [!code ++]
    <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" /> // [!code ++]
  </condition> // [!code ++]
</head>
```

`match="0"` は、「0 なら」という意味です。定休日の水曜は、先に書いた灰色が優先されます。

この条件を、人数の7つのセルに `condition="nobody"` で付けます。

```xml
<sheet name="シフト">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="font-bold h-28 bg-[#EAD7BF]">
      <td>人数</td>
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      <td class="text-right">合計</td>
```

2/4(木) と 2/7(日) の人数が、赤くなりました。そこで働く人を ▼ で選ぶと、赤が消えて、給料も増えます。

## 壁に貼る {#step6}

印刷して、店の壁に貼りましょう。給料は見せたくないので、日付の列までを印刷します。「シフト」シートの `<head>` に、`<print>` を足します。

```xml
<sheet name="シフト">
  <head>
    <!-- … -->
    <column address="J" width="10"/>
    <column address="K" width="12"/>
    <print area="A1:H5" orientation="landscape" paper="a4" fit-width="1" center="horizontal"> // [!code ++]
      <footer> // [!code ++]
        <center>変更したいときは、オーナーに声をかけてください</center> // [!code ++]
      </footer> // [!code ++]
    </print> // [!code ++]
  </head>
```

| 書いたもの | 意味 |
|---|---|
| `area="A1:H5"` | 印刷する範囲。H 列が日曜、5行目がみなとの行 |
| `orientation="landscape"` / `paper="a4"` | 横向き / A4 |
| `fit-width="1"` | 横を1ページに収める |
| `center="horizontal"` | 紙の横の中央に置く |
| `<footer>` | 紙の下に出す文字 |

「シフト」シートで Ctrl+P を押すと、印刷の見本が出ます。

> [!WARNING]
> 隠れるのは、印刷のときだけです。ブックをそのまま渡すと、給料も見えます。

シフト表のできあがりです。次は、売上とバイト代から[利益を出します](/guide/06-cafe-profit)。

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
