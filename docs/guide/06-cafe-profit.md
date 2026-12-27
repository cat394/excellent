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

## 段階1: ほかのシートの合計を使う {#step1}

### まず、知っているやり方で

売上の合計は「売上」シートの E6、材料費は F6、給料の合計は「シフト」シートの K6 にあります。ほかのシートのセルは、Excel と同じように `='売上'!E6` と書きます。`</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  <sheet name="利益">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">今週の利益</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!E6</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!F6</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!K6</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[#EAD7BF]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"'>=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
```

利益は 16,800円。正しく出ました。

### 困ったこと

「売上」シートのホットココアの下に、商品を1つ足して作り直してみてください。

```xml
<tr class="h-24">
  <td>レモンスカッシュ</td>
  <td format='#,##0"円"'>500</td>
  <td format='#,##0"円"'>100</td>
  <td class="text-center">20</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
</tr>
```

「利益」シートの売上が、**10,000円になりました。** 商品が1行増えて、合計が E7 に下がったからです。E6 にあるのは、レモンスカッシュの売上です。商品が増えたのに、利益は赤字になってしまいました。

### 解決: セルに名前を付ける

合計の番地は、行の数で変わります。そこで、番地の代わりに**名前**で呼びます。「売上」シートの、売上の合計のセルに `name` を足します。

```xml
<td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R4C:R[-1]C)</td>
```

「利益」シートの売上の式を、名前に変えます。

```xml
<tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr>
```

売上は 67,600円になりました。合計が何行目に動いても、正しいセルを見てくれます。

材料費とバイト代も、同じように名前にします。

| シート | セル | 足すもの |
|---|---|---|
| 売上 | 材料費の合計 | `name="total_materials"` |
| シフト | 給料の合計 | `name="total_wages"` |

確かめたら、足した商品は消しておきます。「利益」シートは、次のようになります。

```xml {8-10}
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
        <td type="formula-r1c1" format='#,##0"円"'>=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
```

## 段階2: 赤字に気付けるようにする {#step2}

利益がマイナスになったら、ひと目で分かるようにします。5章で覚えた条件が使えます。ブックの `<head>` の、`</head>` のすぐ上に足します。

```xml
<condition name="profit">
  <highlight formula-r1c1="=RC>=0" class="text-[#006100] bg-[#C6EFCE]" />
  <highlight formula-r1c1="=0>RC" class="text-[#9C0006] bg-[#FFC7CE]" />
</condition>
```

利益のセルに、`condition="profit"` を付けます。

```xml
<td type="formula-r1c1" format='#,##0"円"' condition="profit">=R[-3]C-R[-2]C-R[-1]C</td>
```

`RC` は、自分のセルです。`=RC>=0` は「自分が 0 以上なら」、`=0>RC` は「自分が 0 より小さいなら」という意味です。0円以上なら緑、赤字なら赤になります。

## 経営してみる {#play}

できたブックで、試してみてください。

| お題 | ヒント |
|---|---|
| 誰もいない日をなくしても、黒字のままにできる？ | 「シフト」シートで時間を選ぶ |
| カフェラテを50円値上げすると、利益はいくら増える？ | 「売上」シートの値段を書き換える |

## この章はここまで {#done}

| 困ったこと | 解決した書き方 |
|---|---|
| 行が増えると、別のセルを見てしまう | `name` |
| 赤字に気付けない | `<condition>` に式を書く |

シートが4枚になりました。初心者編の最後に、[見た目をまとめて直せる](/guide/07-cafe-style)ようにします。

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
