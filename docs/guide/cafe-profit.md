---
outline: 2
---

# 7. 利益を見る

初心者編 ●●●● ・ **中級者編 ●●●** ・ 上級者編 ○○○

売上から材料費とバイト代を引いて、今週の利益を出します。

| | |
|---|---|
| 売上 | 110,600円 |
| 材料費 | 34,900円 |
| バイト代 | 34,500円 |
| **利益** | **41,200円** |

## 段階1: ほかのシートの合計を使う {#step1}

### まず、知っているやり方で

売上の合計は「売上」シートの E8、材料費は F8、給料の合計は「シフト」シートの K7 にあります。番地で書いてみましょう。`</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  <sheet name="利益">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の利益</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!E8</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!F8</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!K7</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[{{ theme.total }}]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"'>=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
```

利益は 41,200円。正しく出ました。

### 困ったこと

5章と同じように、YAML の `menu` に商品を足して作り直します。

```yaml
  - name: レモンスカッシュ
    note: 練習用に足した商品
    photo: images/latte.jpg
    price: 500
    cost: 100
    sold: 20
```

「利益」シートの売上が、**10,000円になりました。** 商品が1行増えて、合計は E9 に下がっています。E8 にあるのは、レモンスカッシュの売上です。

### 解決: セルに名前を付ける

番地の代わりに、名前で呼びます。まず、「売上」シートの合計の行で、売上と材料費のセルに `name` を足します。3つ並んだ同じ行のうち、**上の2つ**です。

```xml
<td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
<td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
```

「シフト」シートでは、いちばん下の行の、給料の合計に足します。

```xml
<td type="formula-r1c1" format='#,##0"円"' name="total_wages">=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
```

「利益」シートの3つの式を、名前に変えます。

```xml {8-10}
  <sheet name="利益">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の利益</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!total_materials</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!total_wages</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[{{ theme.total }}]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"'>=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
```

売上は 120,600円になりました。合計が何行目に動いても、正しいセルを見てくれます。確かめたら、足した商品は消しておきます。

## 段階2: 赤字に気付けるようにする {#step2}

利益がマイナスになったら、ひと目で分かるようにします。6章で覚えた条件が使えます。上の `<head>` の、`</head>` のすぐ上に足します。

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

0円以上なら緑、赤字なら赤になります。

## 経営してみる {#play}

| お題 | ヒント |
|---|---|
| 人がいない日をなくして、利益を3万円以上残す | 「シフト」シートで時間を選ぶ |
| パンケーキを50円値上げすると、利益はいくら増える？ | 「売上」シートの値段を書き換える |
| 定休日をなくして、毎日開ける | YAML の `closed` を 0 にする。水曜に人を入れると、利益はいくら減る？ |

## 中級者編はここまで {#done}

**計算して、色で知らせて、安心して印刷できるブックができました。** 仕事の帳票も、ここまでの書き方でほとんど作れます。

| 困ったこと | 解決した書き方 |
|---|---|
| どの行も同じ計算になる | `formula-r1c1` |
| 行を足すと、合計から抜ける | `{{ menu.length }}` |
| 日付を全部書き直す | `dates` |
| 数ではない文字が入る | `<rule>` |
| 値を変えても、色が残る | `<condition>` |
| 見せたくない列まで印刷される | `<print area>` |
| 行が増えると、別のセルを見てしまう | `name` |

上級者編では、店が大きくなっても困らないブックにしていきます。まずは、来週の[買い出し](/guide/cafe-shopping)です。

## ここまでのコード {#full}

::: details カフェ.xml の全体（7章まで）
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
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
    </condition>
    <condition name="working">
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
      <highlight min="1" class="bg-[{{ theme.accent }}]" />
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
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
      {{#each menu as item}}
      <tr class="{{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}">
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[#FBF3E4]' : '' }}">
        <td>{{ item.name }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
        <td type="number" format='#,##0"円"'>{{ item.cost }}</td>
        <td type="number" class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[{{ theme.total }}]">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  {{const days = dates(start, end)}}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>変更したいときは、オーナーに声をかけてください</center>
        </footer>
      </print>
    </head>
    <cell address="A1" colspan="{{ days.length + 1 }}" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　シフト表</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>名前</th>
        {{#each days as day}}
        <th type="date" format="m/d([$-411]aaa)" class="w-10" condition="closed">{{ day }}</th>
        {{/each}}
        <th class="w-11">時給</th><th class="w-10">時間</th><th class="w-12">給料</th>
      </tr>
      {{#each staff as person}}
      <tr class="h-24">
        <td>{{ person.name }}</td>
        {{#each days as day}}
        <td type="number" class="text-center" rule="hours" condition="working">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
        {{/each}}
        <td type="number" format='#,##0"円"'>{{ person.wage }}</td>
        <td type="formula-r1c1" class="text-center">=SUM(RC[-{{ days.length + 1 }}]:RC[-2])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[{{ theme.total }}]">
        <td>人数</td>
        {{#each days as day}}
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R[-{{ staff.length }}]C:R[-1]C)</td>
        {{/each}}
        <td class="text-right">合計</td>
        <td type="formula-r1c1" class="text-center">=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_wages">=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  <sheet name="利益">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の利益</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!total_materials</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!total_wages</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[{{ theme.total }}]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="profit">=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
