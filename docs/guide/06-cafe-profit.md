---
outline: 2
---

# 6. 利益を見る

**初心者編 ●●●●●●○** ・ 中級者編 ○○○○ ・ 上級者編 ○○○

売上から材料費とバイト代を引いて、今週の利益を出します。

| | |
|---|---|
| 売上 | 57,600円 |
| 材料費 | 15,900円 |
| バイト代 | 24,900円 |
| **利益** | **16,800円** |

## 合計のセルに名前を付ける {#step1}

使う数は、もう「売上」シートと「シフト」シートの合計の行にあります。ほかのシートから使いやすいように、合計のセルに名前を付けておきます。

「売上」シートの合計の行で2つ、「シフト」シートのいちばん下の行で1つ、`name` を足します。

```xml
<sheet name="売上">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="font-bold h-28 bg-[#EAD7BF]">
      <td colspan="4" class="text-right">合計</td>
      <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R4C:R[-1]C)</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
<!-- … -->
<sheet name="シフト">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="font-bold h-28 bg-[#EAD7BF]">
      <!-- … -->
      <td class="text-right">合計</td>
      <td type="formula-r1c1" class="text-center">=SUM(R4C:R[-1]C)</td>
      <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"' name="total_wages">=SUM(R4C:R[-1]C)</td> // [!code ++]
    </tr>
```

`E6` のような番地でも呼べますが、合計の行は、商品やバイトが増えると下に動きます。名前なら、どこに動いても同じ名前で呼べます。

## 利益シートを作る {#step2}

ほかのシートのセルは、`'シートの名前'!セルの名前` と書きます。`</book>` のすぐ上に、「利益」シートを足してください。

```xml
    </table>
  </sheet>
  <sheet name="利益"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="20"/> // [!code ++]
      <column address="B" width="18"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">今週の利益</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#D7BFA6]"> // [!code ++]
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr> // [!code ++]
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!total_materials</td></tr> // [!code ++]
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!total_wages</td></tr> // [!code ++]
      <tr class="font-bold text-16 h-36"> // [!code ++]
        <td class="bg-[#EAD7BF]">利益</td> // [!code ++]
        <td type="formula-r1c1" format='#,##0"円"'>=R[-3]C-R[-2]C-R[-1]C</td> // [!code ++]
      </tr> // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

利益の式は、「3つ上 − 2つ上 − 1つ上」です。16,800円と出ました。

## 黒字と赤字を色で分ける {#step3}

利益のセルを、黒字なら緑、赤字なら赤にします。ブックの `<head>` に、条件を足します。

```xml
<head>
  <!-- … -->
    <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
  </condition>
  <condition name="profit"> // [!code ++]
    <highlight formula-r1c1="=RC>=0" class="text-[#006100] bg-[#C6EFCE]" /> // [!code ++]
    <highlight formula-r1c1="=0>RC" class="text-[#9C0006] bg-[#FFC7CE]" /> // [!code ++]
  </condition> // [!code ++]
</head>
```

`RC` は、自分のセルです。`=RC>=0` は「自分が 0 以上なら」、`=0>RC` は「自分が 0 より小さいなら」という意味です。

利益のセルに、`condition="profit"` を付けます。

```xml
<sheet name="利益">
  <!-- … -->
  <table address="A3" class="align-middle border border-[#D7BFA6]">
    <!-- … -->
    <tr class="font-bold text-16 h-36">
      <td class="bg-[#EAD7BF]">利益</td>
      <td type="formula-r1c1" format='#,##0"円"'>=R[-3]C-R[-2]C-R[-1]C</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"' condition="profit">=R[-3]C-R[-2]C-R[-1]C</td> // [!code ++]
    </tr>
```

## 経営してみる {#play}

3枚のシートが、式でつながりました。できたブックで、試してみてください。

| お題 | ヒント |
|---|---|
| 誰もいない日をなくしても、黒字のままにできる？ | 「シフト」シートで時間を選ぶ |
| カフェラテを50円値上げすると、利益はいくら増える？ | 「売上」シートの値段を書き換える |

シートが4枚になりました。初心者編の最後に、店の色を[まとめて着せ替えられる](/guide/07-cafe-style)ようにします。

## ここまでのコード {#full}

::: details カフェ.xml の全体（6章まで）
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
    <condition name="profit">
      <highlight formula-r1c1="=RC>=0" class="text-[#006100] bg-[#C6EFCE]" />
      <highlight formula-r1c1="=0>RC" class="text-[#9C0006] bg-[#FFC7CE]" />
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
        <td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R4C:R[-1]C)</td>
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
        <td type="formula-r1c1" format='#,##0"円"' name="total_wages">=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  <sheet name="利益">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">今週の利益</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!total_materials</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!total_wages</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[#EAD7BF]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="profit">=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
