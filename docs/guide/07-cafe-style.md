---
outline: 2
---

# 7. 見た目をまとめる

**初心者編 ●●●●●●●** ・ 中級者編 ○○○○ ・ 上級者編 ○○○

シートが4枚になりました。店の色を変えたり、見た目を直したりするのが、少し大変になっています。

## 段階1: 店の色に名前を付ける {#var}

### まず、知っているやり方で

店の色を、コーヒー色から抹茶色に変えてみます。`カフェ.xml` の `#6F4E37` を探して、`#4B7F52` に書き換えます。

### 困ったこと

**`#6F4E37` は、7か所にあります。** 1か所でも直し忘れると、そこだけコーヒー色のままです。

同じ色を、使う所の数だけ書いているからです。

### 解決: 色を1か所で決めて、名前で使う

`<var>` は、色などの値に名前を付けます。ブックの `<head>` の、いちばん上に書きます。

```xml
<var name="--main" value="#6F4E37" />
```

`--main` は、自分で付けた名前です。`--` で始めるのが決まりです。使う所では、`#6F4E37` の代わりに `--main` と書きます。

```xml
<!-- 前 --> <th class="bg-[#6F4E37]">
<!-- 後 --> <th class="bg-[--main]">
```

7か所とも `--main` にすれば、色を変えるときに直すのは、`<var>` の1行だけです。

線の色、合計の行の色、働く日のピンク色にも、名前を付けておきます。

```xml
<var name="--main" value="#6F4E37" />
<var name="--line" value="#D7BFA6" />
<var name="--total" value="#EAD7BF" />
<var name="--accent" value="#FAD4D8" />
```

まだ書き換えなくて大丈夫です。段階2の後で、まとめて置き換えます。

## 段階2: 同じクラスを何度も書かない {#class}

### まず、知っているやり方で

見出しの文字を、少し大きく（`text-12`）してみます。`カフェ.xml` の中から、次の行を探します。

```xml
<tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
```

### 困ったこと

**メニュー、売上、シフトの、3か所にあります。** 色に名前を付けても、`font-bold text-center h-24 …` という長い組み合わせは、3回書いたままです。

### 解決: クラスの組み合わせに名前を付ける

`<class>` は、クラスの組み合わせに名前を付けます。`<var>` のすぐ下に書きます。

```xml
<class name="t-head" value="font-bold text-center h-24 text-[#FFFFFF] bg-[--main]" />
```

使う所は、とても短くなります。

```xml
<tr class="t-head">
```

文字を大きくしたいときは、`t-head` の1行に `text-12` を足すだけです。3枚のシートが、全部変わります。

題名、表の線、合計の行も、同じようにまとめます。

```xml
<class name="t-title" value="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]" />
<class name="t-table" value="align-middle border border-[--line]" />
<class name="t-head" value="font-bold text-center h-24 text-[#FFFFFF] bg-[--main]" />
<class name="t-total" value="font-bold h-28 bg-[--total]" />
```

## 段階3: 全部を置き換える {#step3}

置き換える所が多いので、`カフェ.xml` の中身を、次のコードに丸ごと貼り替えてください。それぞれの `<sheet>` には、シート見出しの色（`tab-[--main]`）も足してあります。

```xml
<!-- カフェ.xml -->
<book>
  <head>
    <var name="--main" value="#6F4E37" />
    <var name="--line" value="#D7BFA6" />
    <var name="--total" value="#EAD7BF" />
    <var name="--accent" value="#FAD4D8" />
    <class name="t-title" value="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]" />
    <class name="t-table" value="align-middle border border-[--line]" />
    <class name="t-head" value="font-bold text-center h-24 text-[#FFFFFF] bg-[--main]" />
    <class name="t-total" value="font-bold h-28 bg-[--total]" />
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
      <highlight min="1" class="bg-[--accent]" />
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
  <sheet name="メニュー" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="t-title">ねこのひるねカフェ　メニュー</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
  <sheet name="売上" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="t-title">今週の売上</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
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
      <tr class="t-total">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  <sheet name="シフト" class="tab-[--main]">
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
    <cell address="A1" colspan="8" class="t-title">ねこのひるねカフェ　シフト表</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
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
      <tr class="t-total">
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
  <sheet name="利益" class="tab-[--main]">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">今週の利益</cell>
    <table address="A3" class="t-table">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!total_materials</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!total_wages</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[--total]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="profit">=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
</book>
```

見た目は、ほとんど同じです。変わったのは、シート見出しに色が付いたことだけです。

## 店の色を変えてみる {#theme}

ここからが、お楽しみです。4つの `<var>` を次のどれかに貼り替えて、Ctrl+Shift+R を押してみてください。

**抹茶カフェ**

```xml
<var name="--main" value="#4B7F52" />
<var name="--line" value="#B9D1B4" />
<var name="--total" value="#D8E8CF" />
<var name="--accent" value="#FFF0B8" />
```

**いちごのカフェ**

```xml
<var name="--main" value="#B5495B" />
<var name="--line" value="#E8BFC6" />
<var name="--total" value="#F7DADF" />
<var name="--accent" value="#FFF3B0" />
```

**海辺のカフェ**

```xml
<var name="--main" value="#2F6690" />
<var name="--line" value="#B0CCDF" />
<var name="--total" value="#D3E5F0" />
<var name="--accent" value="#FFE3C2" />
```

**4枚のシートの色が、全部まとめて変わりました。**

自分だけの色も作れます。`--main` には、白い文字が読める濃い色を選びます。`--line` と `--total` には、同じ色を薄くしたものを使うと、まとまって見えます。

この先の章では、元のコーヒー色で説明します。好きな色のままでもかまいません。

## 初心者編はここまで {#done}

**計算して、色で知らせて、安心して印刷できるブックが、XML だけで作れました！**

| 章 | できるようになったこと |
|---|---|
| 2. メニューを書く | セルと表を書く。式で計算する。「円」を付ける |
| 3. 写真と色を付ける | 写真を入れる。文字、色、線を整える |
| 4. 売上を計算する | 行を足しても壊れない式を書く |
| 5. シフトを組む | 選んで入力する。条件で色を付ける。印刷する |
| 6. 利益を見る | ほかのシートの合計を、名前で使う |
| 7. 見た目をまとめる | 色とクラスに名前を付ける |

仕事で使う帳票も、ここまでの書き方でほとんど作れます。

中級者編では、商品やバイトが増えても、**同じことを何度も書かずにすむ**ようにします。まずは、[名前を付けて使い回す](/guide/08-cafe-const)ところからです。
