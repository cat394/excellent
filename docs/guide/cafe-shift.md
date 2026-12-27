# 3. シフトを組む

2章の `カフェ.xml` に、「シフト」シートを足します。働く時間を ▼ から選ぶと、給料と、その日の人数が計算されます。

| 名前 | 時給 | 2/1 | 2/2 | 2/3 | 2/4 | 2/5 | 2/6 | 2/7 | 時間 | 給料 |
|---|---|---|---|---|---|---|---|---|---|---|
| ひなた | 1,100円 | 4 | | 6 | | 4 | | | 14 | 15,400円 |
| みなと | 1,150円 | | 6 | | 4 | | 8 | | 18 | 20,700円 |
| あおい | 1,200円 | | | | | 4 | 6 | 8 | 18 | 21,600円 |
| **人数・合計** | | **1** | **1** | **1** | **1** | **2** | **2** | **1** | **50** | **57,700円** |

この章からは、`カフェ.xml` に足す所だけを載せます。全体のコードは、[ページの最後](#full)にあります。

## 段階1: 日付を並べる {#step1}

いちばん下の `</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  {{const days = dates(start, end)}}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <column address="B" width="10"/>
    </head>
    <cell address="A1" colspan="{{ days.length + 2 }}" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ color }}]">{{ shop }}　シフト表</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ color }}]">
        <th>名前</th><th>時給</th>
        {{#each days as day}}<th type="date" format="m/d" class="w-7">{{ day }}</th>{{/each}}
      </tr>
      {{#each staff as person}}
      <tr class="h-24">
        <td>{{ person.name }}</td>
        <td type="number" format='#,##0"円"'>{{ person.wage }}</td>
        {{#each days as day}}<td type="number" class="text-center"/>{{/each}}
      </tr>
      {{/each}}
    </table>
  </sheet>
```

`ねこのひるねカフェ.yaml` を選んで作ると、「シフト」シートが増えます。列には、YAML の `start` から `end` までの日付が並びます。

- `dates(start, end)` は、その間の日付を1日ずつ並べたリストを作ります。
- `{{const days = …}}` で、そのリストに `days` という名前を付けています。日付は見出しと、バイトの行の両方で使うので、名前を付けておくと短く書けます。
- 行は `{{#each staff as person}}` で、列は `{{#each days as day}}` でくり返しています。
- `<td/>` は、空のセルです。`<td></td>` と同じです。

YAML の `end` を `2027-02-14` に変えると、2週間分の表になります。

## 段階2: 時間を ▼ から選ぶ {#step2}

働く時間を、4、6、8 から選べるようにします。選ぶと、オレンジ色が付くようにもします。

まず、いちばん上の `<book>` のすぐ下に、次のコードを貼り付けます。ブック全体で使う決まりを書く所です。

```xml
  <head>
    <rule name="hours" type="list">
      <option>4</option>
      <option>6</option>
      <option>8</option>
    </rule>
    <condition name="working">
      <highlight min="1" class="bg-[#F6D7A7]" />
    </condition>
  </head>
```

次に、「シフト」シートの空のセルに、その2つの決まりを付けます。`<td type="number" class="text-center"/>` の行を、次のように変えます。

```xml
{{#each days as day}}<td type="number" class="text-center" rule="hours" condition="working"/>{{/each}}
```

- `<rule>` は、Excel の「データの入力規則」です。`rule="hours"` と書いたセルで、`<option>` から選べます。
- `<condition>` は、Excel の「条件付き書式」です。`condition="working"` と書いたセルが1以上になると、色が付きます。

休みの日は、空のままにします。間違えて選んだときは、Delete キーで消せます。

## 段階3: 給料と人数を計算する {#step3}

右に「時間」と「給料」の列、下に「人数・合計」の行を足します。「シフト」シートの `<sheet name="シフト">` から `</sheet>` までを、次のコードに置き換えます。

```xml {6,11,18-19,22-26}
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
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
```

人がいない日を赤くするために、上の `<head>` の中、`</head>` のすぐ上に、次のコードも足します。

```xml
    <condition name="nobody">
      <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
    </condition>
```

| 式 | 意味 | 計算していること |
|---|---|---|
| `=SUM(RC[-7]:RC[-1])` | 7つ左から1つ左までの合計 | 1人の働く時間 |
| `=RC2*RC[-1]` | 2列目 × 1つ左 | 給料 ＝ 時給 × 時間 |
| `=COUNT(R[-3]C:R[-1]C)` | 3つ上から1つ上までの、数の入ったセルの個数 | その日の人数 |

`RC[-1]` は「1つ左」ですが、`RC2` のように `[ ]` がない数は「2列目」という決まった場所です。時給はいつもB列にあるので、日付の数が変わっても同じ式で済みます。

最初は全部の日が赤くなっています。▼ で時間を選んで、赤い日をなくしてみてください。

**シフトシートのできあがりです。** 最後の章で、売上とバイト代から[利益を出します](/guide/cafe-profit)。

## ここまでのコード {#full}

::: details カフェ.xml の全体（3章まで）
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
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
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
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
