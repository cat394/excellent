---
outline: 2
---

# 8. 名前を付けて使い回す

初心者編 ●●●●●●● ・ **中級者編 ●○○○** ・ 上級者編 ○○○

ここから中級者編です。店名や値段のように、何か所にも出てくる値を、1か所で決められるようにします。

## `{{ }}` で計算する {#expression}

`{{ }}` の中には、**excellent の式**を書けます。試しに、「メニュー」シートのカフェラテの値段を、次のように変えて、ブックを作ります。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <tr class="t-head"><th>写真</th><th>商品</th><th>値段</th></tr>
    <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr> // [!code --]
    <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>{{ 450 + 50 }}</td></tr> // [!code ++]
    <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
```

セルには「500円」と出ます。excellent は、ブックを作るときにこの式を計算して、`{{ }}` を答えに置き換えます。`500` と書いたのと同じです。

2章で使った `type="formula"` は、Excel の式です。計算するときが違います。

| 式 | だれが、いつ計算するか | セルに入るもの |
|---|---|---|
| excellent の式 `{{ 450 + 50 }}` | excellent が、ブックを作るとき | `500` という数 |
| Excel の式 `=B4+50` | Excel が、ブックを開いているとき | 式 |

Excel で値を変えたときに、答えも変わってほしい所は、Excel の式にします。

試し終わったら、`{{ 450 + 50 }}` は `450` に戻しておきます。

## 店名を1か所で決める {#step1}

excellent の式では、値に付けた名前も使えます。店名は今、「メニュー」と「シフト」の2枚のシートに書いてあるので、`shop` という名前を付けましょう。`<book>` のすぐ下に、次の1行を足します。

```xml
<!-- カフェ.xml -->
<book>
  {{const shop = 'ねこのひるねカフェ'}} // [!code ++]
  <head>
```

`{{const 名前 = 値}}` で、値に名前が付きます。文字は `'` で囲みます。

この行は名前を決めるだけで、セルには何も出ません。使う所では、`{{ }}` の中に名前を書きます。2枚のシートの題名を、次のように直してください。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
    <column address="C" width="12"/>
  </head>
  <cell address="A1" colspan="3" class="t-title">ねこのひるねカフェ　メニュー</cell> // [!code --]
  <cell address="A1" colspan="3" class="t-title">{{ shop }}　メニュー</cell> // [!code ++]
  <table address="A3" class="t-table">
<!-- … -->
<sheet name="シフト" class="tab-[--main]">
  <!-- … -->
    </print>
  </head>
  <cell address="A1" colspan="8" class="t-title">ねこのひるねカフェ　シフト表</cell> // [!code --]
  <cell address="A1" colspan="8" class="t-title">{{ shop }}　シフト表</cell> // [!code ++]
  <table address="A3" class="t-table">
```

ブックを作ると、`{{ shop }}` の所に店名が入ります。

7章の `<var>` と似ていますが、`<var>` は色や大きさなど `class` の中で使う値のためのものです。`{{const}}` は、セルの文字にも、属性にも使えます。

`{{const shop = …}}` の店名を変えて、作ってみてください。2枚のシートの題名が、一緒に変わります。

## 値段を1か所で決める {#step2}

値段も、「メニュー」と「売上」の両方に書いてあります。`shop` のすぐ下に、2行足します。数は、`'` で囲みません。

```xml
<book>
  {{const shop = 'ねこのひるねカフェ'}}
  {{const latte_price = 450}} // [!code ++]
  {{const cocoa_price = 480}} // [!code ++]
  <head>
```

2枚のシートで、カフェラテの `450` を `{{ latte_price }}` に、ホットココアの `480` を `{{ cocoa_price }}` に変えます。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
  <cell address="A1" colspan="3" class="t-title">{{ shop }}　メニュー</cell>
  <table address="A3" class="t-table">
    <tr class="t-head"><th>写真</th><th>商品</th><th>値段</th></tr>
    <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr> // [!code --]
    <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr> // [!code --]
    <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>{{ latte_price }}</td></tr> // [!code ++]
    <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>{{ cocoa_price }}</td></tr> // [!code ++]
  </table>
</sheet>
<sheet name="売上" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <!-- … -->
    </tr>
    <tr class="h-24">
      <td>カフェラテ</td>
      <td format='#,##0"円"'>450</td> // [!code --]
      <td format='#,##0"円"'>{{ latte_price }}</td> // [!code ++]
      <td format='#,##0"円"'>120</td>
    <!-- … -->
    </tr>
    <tr class="h-24">
      <td>ホットココア</td>
      <td format='#,##0"円"'>480</td> // [!code --]
      <td format='#,##0"円"'>{{ cocoa_price }}</td> // [!code ++]
      <td format='#,##0"円"'>140</td>
```

これで、値上げをするときは1か所を直すだけです。メニューも、売上も、利益も変わります。

名前を付けた値は、計算にも使えます。`{{ latte_price + 50 }}` と書くと、カフェラテより50円高い値段になります。

## 定休日を1か所で決める {#step3}

条件の式にある `=WEEKDAY(R3C)=4` の `4` は、水曜のことでした。同じ式が3か所にあるので、これにも名前を付けます。`shop` のすぐ下に足してください。

```xml
<book>
  {{const shop = 'ねこのひるねカフェ'}}
  {{const closed = 4}} // [!code ++]
  {{const latte_price = 450}}
```

3か所の `4` を、`{{ closed }}` に変えます。`{{ }}` は、このように属性の中にも書けます。

```xml
<head>
  <!-- … -->
  </rule>
  <condition name="closed">
    <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" /> // [!code --]
    <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" /> // [!code ++]
  </condition>
  <condition name="working">
    <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" /> // [!code --]
    <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" /> // [!code ++]
    <highlight min="1" class="bg-[--accent]" />
  </condition>
  <condition name="nobody">
    <highlight formula-r1c1="=WEEKDAY(R3C)=4" class="text-[#595959] bg-[#D9D9D9]" /> // [!code --]
    <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" /> // [!code ++]
    <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
```

`closed` を `2` に変えると、灰色の列が月曜に移ります。

次の章では、商品とバイトを増やします。商品が増えても、[同じ形の行は1回だけ書けば](/guide/09-cafe-each)すみます。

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
