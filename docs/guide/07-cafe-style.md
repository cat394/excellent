---
outline: 2
---

# 7. 見た目をまとめる

**初心者編 ●●●●●●●** ・ 中級者編 ○○○○ ・ 上級者編 ○○○

店の色を、好きな色に着せ替えられるようにします。今のコードには、コーヒー色の `#6F4E37` が7か所に書いてあります。色に名前を付けて、1か所で決められるようにしましょう。

## 色に名前を付ける {#var}

`<var>` は、色などの値に名前を付けます。ブックの `<head>` の、いちばん上に書きます。

```xml
<book>
  <head>
    <var name="--main" value="#6F4E37" /> // [!code ++]
    <var name="--line" value="#D7BFA6" /> // [!code ++]
    <var name="--total" value="#EAD7BF" /> // [!code ++]
    <var name="--accent" value="#FAD4D8" /> // [!code ++]
    <rule name="hours" type="list">
```

`--main` は題名と見出し、`--line` は線、`--total` は合計の行、`--accent` は目立たせる所の色です。名前は自由に決められますが、`--` で始めます。

使う所では、色の番号の代わりに、名前を書きます。

```xml
<tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"> // [!code --]
<tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[--main]"> // [!code ++]
```

色を使っている所はたくさんあるので、まだ書き換えなくて大丈夫です。後で、まとめて入れ替えます。

## クラスの組み合わせに名前を付ける {#class}

見出しの行の `class` は、どのシートでも同じ長い組み合わせです。これにも、`<class>` で名前を付けられます。`<var>` のすぐ下に書きます。

```xml
<head>
  <!-- … -->
  <var name="--total" value="#EAD7BF" />
  <var name="--accent" value="#FAD4D8" />
  <class name="t-title" value="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]" /> // [!code ++]
  <class name="t-table" value="align-middle border border-[--line]" /> // [!code ++]
  <class name="t-head" value="font-bold text-center h-24 text-[#FFFFFF] bg-[--main]" /> // [!code ++]
  <class name="t-total" value="font-bold h-28 bg-[--total]" /> // [!code ++]
  <rule name="hours" type="list">
```

上から、題名、表、見出しの行、合計の行です。使う所は、とても短くなります。

```xml
<tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[--main]"> // [!code --]
<tr class="t-head"> // [!code ++]
```

`<var>` と `<class>` は、どちらも名前を付けるものですが、付ける相手が違います。

| | 名前を付ける相手 | 使い方 |
|---|---|---|
| `<var>` | 色などの**値1つ** | `bg-[--main]` のように、`[ ]` の中に書く |
| `<class>` | **クラスの組み合わせ** | `class="t-head"` のように、そのまま書く |

`--main` はただの色なので、背景に使うのか、文字に使うのかを、`bg-[ ]` や `text-[ ]` で決めます。`t-head` には「太字、中央、背景はコーヒー色」のように、見た目が全部入っているので、名前を書くだけで使えます。

`t-head` の中でも、`bg-[--main]` と `<var>` の名前を使っています。`--main` の色を変えると、`t-head` を使った見出しの色も変わります。

## 全部を置き換える {#step3}

`<var>` と `<class>` を使うように、全部のシートを直します。置き換える所が多いので、**`カフェ.xml` の中身を全部消して**、次のコードを貼り付けてください。それぞれの `<sheet>` には、シート見出しの色（`tab-[--main]`）も足してあります。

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

シート見出しに、色が付きました。ほかの見た目は、前と同じです。

## 店を着せ替える {#theme}

4つの `<var>` を次のどれかに貼り替えて、Ctrl+Shift+R を押してみてください。**4枚のシートの色が、全部まとめて変わります。**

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

自分だけの色も作れます。`--main` には、白い文字が読める濃い色を選びます。`--line` と `--total` には、同じ色を薄くしたものを使うと、まとまって見えます。

`<class>` も試してみましょう。`t-head` の `value` に `text-12` を足すと、3枚のシートの見出しの文字が、全部大きくなります。

この先の章では、元のコーヒー色で説明します。好きな色のままでもかまいません。

## 初心者編はここまで {#done}

**計算して、色で知らせて、印刷できるブックが、XML だけで作れました！** 仕事で使う帳票も、ここまでの書き方でほとんど作れます。

中級者編では、店名や商品を1か所に書いて、使い回せるようにします。まずは、[値に名前を付ける](/guide/08-cafe-const)ところからです。
