# 4. 利益を見る

最後に、売上からバイト代などを引いて、今週の利益を出します。

| | |
|---|---|
| 売上 | 110,600円 |
| 材料費 | 34,900円 |
| バイト代 | 57,700円 |
| **利益** | **18,000円** |

[3章の表](/guide/cafe-shift)のとおりにシフトを入れると、この金額になります。

## 段階1: 合計のセルに名前を付ける {#step1}

「利益」シートから、ほかのシートの合計を使います。ただ、合計の行の番号は、商品やバイトの数で変わります。そこで、合計のセルに名前を付けて、名前で呼べるようにします。

「売上」シートの合計の行にある、売上と材料費のセルに `name` を足します。3つ並んだ同じ行のうち、**上の2つ**です。

```xml
<td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
<td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
```

「シフト」シートでは、いちばん下の行の、給料の合計に `name` を足します。

```xml
<td type="formula-r1c1" format='#,##0"円"' name="total_wages">=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
```

見た目は変わりませんが、できたブックでそのセルを選ぶと、左上の欄に `total_sales` のような名前が出ます。

## 段階2: 利益シートを作る {#step2}

いちばん下の `</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  <sheet name="利益">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ color }}]">今週の利益</cell>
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
```

`<head>` の `</head>` のすぐ上に、利益の色の決まりも足します。

```xml
    <condition name="profit">
      <highlight formula-r1c1="=RC>=0" class="text-[#006100] bg-[#C6EFCE]" />
      <highlight formula-r1c1="=0>RC" class="text-[#9C0006] bg-[#FFC7CE]" />
    </condition>
```

`='売上'!total_sales` は、「売上」シートの `total_sales` という名前のセルを使う式です。0円以上なら緑、赤字なら赤になります。

**これで、1章の完成品と同じブックのできあがりです。** 開店おめでとうございます！

## 経営してみる {#play}

作ったブックで、次のお題に挑戦してみてください。

| お題 | ヒント |
|---|---|
| 人がいない日をなくして、利益を3万円以上残す | 「シフト」シートで時間を選ぶ |
| タルトを50円値上げすると、利益はいくら増える？ | 「売上」シートの値段を書き換える |
| バイトを1人増やす | YAML の `staff` に2行足して、作り直す |
| 売れた数が50以上の商品を、緑の文字にする | [条件でクラスを付ける](/template/#class) |
| 商品の写真を入れる | [画像を置く](/xml/cells#img) |
| 2号店を開く | YAML をコピーして、別の名前で保存して書き換える。`カフェ.xml` は同じものを使える |

仕事で使う帳票も、作り方は同じです。見積書やガントチャートの完成品が、[すぐに試せる例](/guide/getting-started#examples)にあります。詳しい書き方は、[テンプレートとYAML](/template/)と[セルと表](/xml/cells)にあります。

## 完成したコード {#full}

::: details カフェ.xml の全体（完成）
```xml
<!-- カフェ.xml -->
<book>
  <head>
    <rule name="hours" type="list">
      <option>4</option>
      <option>6</option>
      <option>8</option>
    </rule>
    <condition name="working">
      <highlight min="1" class="bg-[#F6D7A7]" />
    </condition>
    <condition name="nobody">
      <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
    </condition>
    <condition name="profit">
      <highlight formula-r1c1="=RC>=0" class="text-[#006100] bg-[#C6EFCE]" />
      <highlight formula-r1c1="=0>RC" class="text-[#9C0006] bg-[#FFC7CE]" />
    </condition>
  </head>
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ color }}]">{{ shop }}　今週の売上</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ color }}]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[#FBF3E4]' : '' }} {{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}">
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
        <td type="number" format='#,##0"円"'>{{ item.cost }}</td>
        <td type="number" class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[#EAD7BF]">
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
      <column address="B" width="10"/>
    </head>
    <cell address="A1" colspan="{{ days.length + 4 }}" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ color }}]">{{ shop }}　シフト表</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ color }}]">
        <th>名前</th><th>時給</th>
        {{#each days as day}}<th type="date" format="m/d" class="w-7">{{ day }}</th>{{/each}}
        <th class="w-10">時間</th><th class="w-12">給料</th>
      </tr>
      {{#each staff as person}}
      <tr class="h-24">
        <td>{{ person.name }}</td>
        <td type="number" format='#,##0"円"'>{{ person.wage }}</td>
        {{#each days as day}}<td type="number" class="text-center" rule="hours" condition="working"/>{{/each}}
        <td type="formula-r1c1" class="text-center">=SUM(RC[-{{ days.length }}]:RC[-1])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC2*RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[#EAD7BF]">
        <td colspan="2" class="text-right">人数・合計</td>
        {{#each days as day}}<td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R[-{{ staff.length }}]C:R[-1]C)</td>{{/each}}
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
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ color }}]">今週の利益</cell>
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
