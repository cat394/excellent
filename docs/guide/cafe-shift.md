# 3. シフトを組む

2章の `カフェ.xml` に、「シフト」シートを足します。働く時間を ▼ から選ぶと、給料と、その日の人数が計算されます。

| 名前 | 2/1(月) | 2/2(火) | 2/3(水) | 2/4(木) | 2/5(金) | 2/6(土) | 2/7(日) | 時給 | 時間 | 給料 |
|---|---|---|---|---|---|---|---|---|---|---|
| ひなた | 4 | | 定休日 | | 4 | | | 1,100円 | 8 | 8,800円 |
| みなと | | 6 | 定休日 | | | 8 | | 1,150円 | 14 | 16,100円 |
| あおい | | | 定休日 | | | | 8 | 1,200円 | 8 | 9,600円 |
| **人数** | **1** | **1** | **0** | **0** | **1** | **1** | **1** | **合計** | **30** | **34,500円** |

（水曜は、文字ではなく灰色の背景で表します。）

| 段階 | 使うもの | ブックの変化 |
|---|---|---|
| [1](#step1) | `dates` | 日付が横に並ぶ |
| [2](#step2) | くり返しの中の `{{#if}}` | 決まっているシフトが入る |
| [3](#step3) | 入力規則、条件付き書式 | ▼ で選べて、色が付く。定休日は灰色になる |
| [4](#step4) | 式 | 給料と人数が計算される |
| [5](#step5) | 印刷の設定 | 給料を隠して印刷できる |

この章からは、`カフェ.xml` に足す所だけを載せます。全体のコードは、[ページの最後](#full)にあります。

## 段階1: 日付を並べる {#step1}

いちばん下の `</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  {{const days = dates(start, end)}}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
    </head>
    <cell address="A1" colspan="{{ days.length + 1 }}" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　シフト表</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>名前</th>
        {{#each days as day}}
        <th type="date" format="m/d([$-411]aaa)" class="w-10">{{ day }}</th>
        {{/each}}
      </tr>
      {{#each staff as person}}
      <tr class="h-24">
        <td>{{ person.name }}</td>
        {{#each days as day}}
        <td type="number" class="text-center"/>
        {{/each}}
      </tr>
      {{/each}}
    </table>
  </sheet>
```

`ねこのひるねカフェ.yaml` を選んで作ると、「シフト」シートが増えます。列には、YAML の `start` から `end` までの日付が並びます。

- `dates(start, end)` は、その間の日付を1日ずつ並べたリストを作ります。
- `{{const days = …}}` で、そのリストに `days` という名前を付けています。日付は何度も使うので、名前を付けておくと短く書けます。
- 行は `{{#each staff as person}}` で、列は `{{#each days as day}}` でくり返しています。
- `format="m/d([$-411]aaa)"` は「2/1(月)」と表示します。`aaa` が曜日で、`[$-411]` は日本語で出す印です。
- `<td/>` は、空のセルです。`<td></td>` と同じです。

## 段階2: 決まっているシフトを入れる {#step2}

空の表だけだと、何を入れればよいか分かりません。YAML の `shifts` に書いてあるシフトを、最初から入れておきます。

```yaml
staff:
  - name: ひなた
    wage: 1100
    shifts:
      - date: 2027-02-01
        hours: 4
```

`<td type="number" class="text-center"/>` の行を、次のように変えます。

```xml
<td type="number" class="text-center">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
```

長いですが、外側から順に読むと分かります。

1. `{{#if person.shifts}}`：シフトが書いてある人なら
2. `{{#each person.shifts as shift}}`：その人のシフトを1つずつ見て
3. `{{#if shift.date == day}}`：日付がこの列と同じなら
4. `{{ shift.hours }}`：時間を入れる

日付は、`2027-02-01` のように、年4けた、月と日を2けたで書いてください。`2027/2/1` と書くと、同じ日付とみなされません。

## 段階3: ▼ で選び、定休日を灰色にする {#step3}

時間を 4、6、8 から選べるようにします。選ぶと色が付き、定休日の水曜は灰色になるようにもします。

まず、いちばん上の `<book>` のすぐ下に、次のコードを貼り付けます。ブック全体で使う決まりを書く所です。

```xml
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
  </head>
```

次に、「シフト」シートの2か所に、その決まりを付けます。日付の見出しには `condition="closed"` を、

```xml
<th type="date" format="m/d([$-411]aaa)" class="w-10" condition="closed">{{ day }}</th>
```

時間のセルには `rule="hours" condition="working"` を足します。

```xml
<td type="number" class="text-center" rule="hours" condition="working">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
```

- `<rule>` は、Excel の「データの入力規則」です。`rule="hours"` と書いたセルで、`<option>` から選べます。
- `<condition>` は、Excel の「条件付き書式」です。中の `<highlight>` は、上に書いたものが優先されます。`working` なら、定休日の灰色が先で、1以上の数の色が後です。
- `WEEKDAY(R3C)` は、「同じ列の3行目」にある日付の曜日を、日曜を1とした番号で返します。`{{ closed }}` に YAML の 4 が入るので、水曜が灰色になります。

YAML の `closed` を 2 に変えて作り直すと、定休日が月曜に変わります。

## 段階4: 給料と人数を計算する {#step4}

右に「時給」「時間」「給料」の列、下に「人数」の行を足します。`<sheet name="シフト">` から `</sheet>` までを、次のコードに置き換えます。

```xml {12,20-22,25-26,28,30-32}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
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
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
```

人がいない日を赤くするために、上の `<head>` の中、`</head>` のすぐ上に、次のコードも足します。

```xml
    <condition name="nobody">
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
      <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
    </condition>
```

| 式 | 意味 | 計算していること |
|---|---|---|
| `=SUM(RC[-8]:RC[-2])` | 8つ左から2つ左までの合計 | 1人の働く時間（7日分） |
| `=RC[-2]*RC[-1]` | 2つ左 × 1つ左 | 給料 ＝ 時給 × 時間 |
| `=COUNT(R[-3]C:R[-1]C)` | 3つ上から1つ上までの、数の入ったセルの個数 | その日の人数 |

定休日の人数は 0 ですが、灰色を先に書いているので、赤くなりません。

## 段階5: 給料を隠して印刷する {#step5}

シフト表は、紙に印刷して店に貼ります。でも、時給や給料はほかの人に見せたくありません。印刷する範囲を、シフトの所だけにします。

「シフト」シートの `<head>` の中、`<column …/>` のすぐ下に、次のコードを足します。

```xml
      <print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>変更したいときは、オーナーに声をかけてください</center>
        </footer>
      </print>
```

Ctrl+P を押すと、A4 横の印刷プレビューに、名前と日付の表だけが出ます。「人数」の行と、時給、時間、給料の列は出ません。

| 書いたもの | 意味 |
|---|---|
| `area="A1:H6"` | A1 から H6 だけを印刷する。バイトの人数で変わるので、6 は `{{ staff.length + 3 }}`（人数＋上の3行）と書いています |
| `orientation="landscape"` / `paper="a4"` | 横向き / A4 |
| `fit-width="1"` | 横を1ページに収める |
| `center="horizontal"` | 紙の横の中央に置く |
| `<footer>` | 紙の下に出す文字 |

`H` は、7日分の最後の列です。YAML の `end` を変えて日数が変わったら、`H` も最後の日付の列に直します（14日分なら `O`）。

隠れるのは、印刷のときだけです。ブックをそのまま渡すと、給料も見えるので気を付けてください。

**シフトシートのできあがりです。** 次は、売上とバイト代から[利益を出します](/guide/cafe-profit)。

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
  </head>
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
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
      <tr class="font-bold h-28 bg-[{{ theme.total }}]">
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
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
