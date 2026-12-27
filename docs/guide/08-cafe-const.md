---
outline: 2
---

# 8. 名前を付けて使い回す

初心者編 ●●●●●●● ・ **中級者編 ●○○○** ・ 上級者編 ○○○

ここから中級者編です。初心者編で作ったブックは、もう十分に使えます。でも `カフェ.xml` を見ると、同じことを何度も書いている所が、まだたくさんあります。それを減らしていきます。

この章が終わっても、できるブックの見た目は変わりません。変わるのは、直しやすさです。

## 段階1: 店名を1か所で決める {#step1}

### まず、知っているやり方で

店名を、好きな名前に変えてみます。

### 困ったこと

**「メニュー」と「シフト」の、2か所を直すことになります。** 7章の `<var>` で名前を付けられるのは、色や大きさのような、`class` の中で使う値だけです。セルに出す文字には使えません。

### 解決: `{{const}}` で名前を付ける

`<book>` のすぐ下に、次の1行を足します。

```xml
{{const shop = 'ねこのひるねカフェ'}}
```

「`shop` という名前は、`ねこのひるねカフェ` のことだ」という意味です。文字は、`'` で囲みます。

使う所では、名前を `{{ }}` で囲みます。

```xml
<cell address="A1" colspan="3" class="t-title">{{ shop }}　メニュー</cell>
```

`{{ shop }}` の所に、店名が入ります。「シフト」シートの題名も、同じように直します。

```xml
<cell address="A1" colspan="8" class="t-title">{{ shop }}　シフト表</cell>
```

作ってみると、見た目は前と同じです。

### 遊んでみる

`{{const shop = …}}` の店名を変えてみてください。直すのは1か所だけなのに、2枚のシートの題名が変わります。

## 段階2: 定休日を1か所で決める {#step2}

### 困ったこと

定休日を、水曜から月曜に変えたくなりました。`<condition>` の中の `=WEEKDAY(R3C)=4` を直しますが、**同じものが3か所にあります。** それに、しばらくして見ると、`4` が何のことか思い出せません。

### 解決: 数にも名前を付ける

`shop` のすぐ下に、1行足します。数は、`'` で囲みません。

```xml
{{const closed = 4}}
```

3か所の `4` を、`{{ closed }}` に変えます。

```xml
<highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
```

`{{ }}` は、このように属性の中でも使えます。`closed` という名前が付いたので、何の数かも分かるようになりました。

### 遊んでみる

`closed` を `2` に変えてみてください。灰色の列が、月曜に移ります。

## 段階3: 値段を1か所で決める {#step3}

### 困ったこと

カフェラテを 500円に値上げします。値段は、「メニュー」と「売上」の両方に書いてあります。**片方だけ直すと、お客さんに見せる値段と、計算に使う値段が、ずれてしまいます。**

### 解決: 値段にも名前を付ける

`closed` のすぐ下に、2行足します。

```xml
{{const latte_price = 450}}
{{const cocoa_price = 480}}
```

「メニュー」と「売上」のカフェラテの値段を、`{{ latte_price }}` に変えます。ホットココアは `{{ cocoa_price }}` です。

```xml
<td format='#,##0"円"'>{{ latte_price }}</td>
```

`latte_price` を変えると、メニューも、売上も、利益も、全部いっしょに変わります。

### `{{ }}` の中で計算する

`{{ }}` の中には、計算も書けます。カフェラテの値段を、次のようにしてみてください。

```xml
<td format='#,##0"円"'>{{ latte_price + 50 }}</td>
```

「500円」と出ました。

2章の `type="formula"` も計算ですが、計算するときが違います。

| 書き方 | いつ計算するか | セルに入るもの |
|---|---|---|
| `{{ latte_price + 50 }}` | ブックを作るとき | `500` という数 |
| `type="formula"` の `=B4+50` | Excel で開いているとき | 式 |

Excel で値を変えたときに、答えも変わってほしいなら、`type="formula"` を使います。試し終わったら、`{{ latte_price }}` に戻しておきます。

## この章はここまで {#done}

| 困ったこと | 解決した書き方 |
|---|---|
| 同じ文字や数を、何か所も直す | `{{const 名前 = 値}}` と `{{ 名前 }}` |
| 数の意味が分からなくなる | 名前を付ける |

でも、このやり方だと、商品が1つ増えるたびに、名前も1つ増えます。商品が20個なら、`…_price` を20個も考えることになります。次の章で、[たくさんの値を1つの名前でまとめます](/guide/09-cafe-each)。

## ここまでのコード {#full}

::: details カフェ.xml の全体（8章まで）
```xml
<!-- カフェ.xml -->
<book>
  {{const shop = 'ねこのひるねカフェ'}}
  {{const closed = 4}}
  {{const latte_price = 450}}
  {{const cocoa_price = 480}}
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
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
    </condition>
    <condition name="working">
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
      <highlight min="1" class="bg-[--accent]" />
    </condition>
    <condition name="nobody">
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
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
    <cell address="A1" colspan="3" class="t-title">{{ shop }}　メニュー</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>{{ latte_price }}</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>{{ cocoa_price }}</td></tr>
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
        <td format='#,##0"円"'>{{ latte_price }}</td>
        <td format='#,##0"円"'>120</td>
        <td class="text-center">80</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      <tr class="h-24">
        <td>ホットココア</td>
        <td format='#,##0"円"'>{{ cocoa_price }}</td>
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
    <cell address="A1" colspan="8" class="t-title">{{ shop }}　シフト表</cell>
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
:::
