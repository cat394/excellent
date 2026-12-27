---
outline: 2
---

# 6. シフトを組む

初心者編 ●●●● ・ **中級者編 ●●○** ・ 上級者編 ○○○

バイトの予定表を作ります。働く時間を ▼ から選ぶと、給料と、その日の人数が計算されます。

| 名前 | 2/1(月) | 2/2(火) | 2/3(水) | 2/4(木) | 2/5(金) | 2/6(土) | 2/7(日) | 時給 | 時間 | 給料 |
|---|---|---|---|---|---|---|---|---|---|---|
| ひなた | 4 | | 定休日 | | 4 | | | 1,100円 | 8 | 8,800円 |
| みなと | | 6 | 定休日 | | | 8 | | 1,150円 | 14 | 16,100円 |
| あおい | | | 定休日 | | | | 8 | 1,200円 | 8 | 9,600円 |
| **人数** | **1** | **1** | **0** | **0** | **1** | **1** | **1** | **合計** | **30** | **34,500円** |

（水曜は、文字ではなく灰色の背景で表します。）

全体のコードは、[ページの最後](#full)にあります。

## 段階1: 日付を並べる {#step1}

### まず、知っているやり方で

1週間分の見出しを、1つずつ書く方法があります。

```xml
<th type="date" format="m/d([$-411]aaa)" class="w-10">2027-02-01</th>
<th type="date" format="m/d([$-411]aaa)" class="w-10">2027-02-02</th>
<th type="date" format="m/d([$-411]aaa)" class="w-10">2027-02-03</th>
<th type="date" format="m/d([$-411]aaa)" class="w-10">2027-02-04</th>
<th type="date" format="m/d([$-411]aaa)" class="w-10">2027-02-05</th>
<th type="date" format="m/d([$-411]aaa)" class="w-10">2027-02-06</th>
<th type="date" format="m/d([$-411]aaa)" class="w-10">2027-02-07</th>
```

`type="date"` は「日付」という意味です。`format="m/d([$-411]aaa)"` は「2/1(月)」と表示します。`aaa` が曜日で、`[$-411]` は日本語で出す印です。

### 困ったこと

来週のシフト表を作るには、7つの日付を全部書き直します。2週間分にするなら、見出しを7つ、その下の空のセルも7つ足します。月末をまたぐと、書き間違いもしそうです。

### 解決: 始まりと終わりだけを決める

YAML には、`start` と `end` だけが書いてあります。`dates(start, end)` は、その間の日付を1日ずつ並べたリストを作ります。`</book>` のすぐ上に、次のコードを貼り付けます。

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
        <td class="text-center"/>
        {{/each}}
      </tr>
      {{/each}}
    </table>
  </sheet>
```

- `{{const days = …}}` で、日付のリストに `days` という名前を付けています。何度も使うので、名前があると短く書けます。
- 行は `{{#each staff as person}}` で、列は `{{#each days as day}}` でくり返しています。
- `<td/>` は、空のセルです。

来週の分は、YAML の2つの日付を変えるだけで作れます。

## 段階2: 決まっているシフトを入れる {#step2}

### まず、知っているやり方で

できたブックの空のセルに、`4` や `6` を入れてみてください。入れたら、Ctrl+Shift+R で作り直します。

### 困ったこと

**入れたシフトが、全部消えました。** ブックは毎回、YAML と XML から新しく作られるからです。Excel で手で入れたものは、YAML にも XML にも書かれていないので、残りません。

これでは、バイトが1人増えて作り直すたびに、全員分を入れ直すことになります。

### 解決: 決まっているシフトは YAML に書く

YAML の `shifts` に、日付と時間が書いてあります。

```yaml
staff:
  - name: ひなた
    wage: 1100
    shifts:
      - date: 2027-02-01
        hours: 4
```

これを表に入れるため、`<td class="text-center"/>` の行を、次の行に置き換えます。

```xml
<td class="text-center">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
```

長いですが、外側から順に読むと分かります。

1. `{{#if person.shifts}}`：シフトが書いてある人なら
2. `{{#each person.shifts as shift}}`：その人のシフトを1つずつ見て
3. `{{#if shift.date == day}}`：日付がこの列と同じなら
4. `{{ shift.hours }}`：時間を入れる

日付は `2027-02-01` のように、月と日を2けたで書いてください。`2027/2/1` と書くと、同じ日付とみなされません。

## 段階3: 入力の間違いを防ぐ {#step3}

### 困ったこと

シフト表は、ほかの人も入力します。空のセルに「4時間」と入れてみてください。そのまま入ってしまいます。これは数ではなく文字なので、後で給料を計算するときに、数えてもらえません。`40` と打ち間違えても、気付けません。

### 解決: 選べる値を決めておく

いちばん上の `<book>` のすぐ下に、ブック全体で使う決まりを書きます。

```xml
<head>
  <rule name="hours" type="list">
    <option>4</option>
    <option>6</option>
    <option>8</option>
  </rule>
</head>
```

時間のセルには、`rule="hours"` を足します。

```xml
<td class="text-center" rule="hours">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
```

▼ から 4、6、8 を選べるようになりました。「4時間」や 40 は入りません。Excel の「データの入力規則」と同じものです。

## 段階4: 働く日と定休日を、色で見せる {#step4}

### まず、知っているやり方で

できたブックで、ひなたの 2/1 のセルを、Excel でピンク色に塗ってみてください。

### 困ったこと

そのセルを Delete キーで消して、休みに変えます。**休みになったのに、ピンク色が残っています。** シフトを変えるたびに、塗り直すことになります。

### 解決: 色を付ける条件を決めておく

色を直接塗らずに、「1以上の数が入っていたら、ピンク色にする」と決めておきます。上の `<head>` の中、`</rule>` のすぐ下に、次のコードを足します。

```xml
<condition name="working">
  <highlight min="1" class="bg-[{{ theme.accent }}]" />
</condition>
```

時間のセルには、`condition="working"` を足します。

```xml
<td class="text-center" rule="hours" condition="working">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
```

働く日が、ピンク色になりました。今度は、ひなたの 2/1 のセルを消すと、**色も一緒に消えます。** Excel の「条件付き書式」と同じものです。

### 定休日を灰色にする

水曜は定休日なので、灰色にしましょう。`working` に、1行足します。

```xml {2}
<condition name="working">
  <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
  <highlight min="1" class="bg-[{{ theme.accent }}]" />
</condition>
```

- `R3C` は、「同じ列の3行目」です。3行目には、日付が並んでいます。
- `WEEKDAY` は、日付の曜日を番号で返します。日曜が 1 なので、水曜は 4 です。
- `{{ closed }}` には、YAML に書いた 4 が入ります。

つまり、「上の日付が水曜なら、灰色にする」という意味です。`<highlight>` は、上に書いたものが優先されます。

日付の見出しも、水曜だけ灰色にします。見出しにはピンク色が要らないので、灰色だけの条件を、`working` のすぐ上に足します。

```xml
<condition name="closed">
  <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
</condition>
```

日付の見出しに、`condition="closed"` を足します。

```xml
<th type="date" format="m/d([$-411]aaa)" class="w-10" condition="closed">{{ day }}</th>
```

水曜の列が、上から下まで灰色になりました。

## 段階5: 給料と人数を計算する {#step5}

5章で覚えた「自分のセルから見た場所」の式を使います。

### 1人分の給料を出す

まず、見出しに3つの列を足します。日付の見出しの、`{{/each}}` のすぐ下に書きます。

```xml
<th class="w-11">時給</th><th class="w-10">時間</th><th class="w-12">給料</th>
```

次に、バイトの行にも3つのセルを足します。時間のセルの、`{{/each}}` のすぐ下です。

```xml
<td format='#,##0"円"'>{{ person.wage }}</td>
<td type="formula-r1c1" class="text-center">=SUM(RC[-{{ days.length + 1 }}]:RC[-2])</td>
<td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
```

- 時間は、7日分の合計です。日付が7つなら `=SUM(RC[-8]:RC[-2])` になり、8つ左から2つ左までを足します。1つ左は時給なので、足しません。
- 給料は、2つ左の時給 × 1つ左の時間です。

ひなたの給料は、8,800円になりました。

### その日の人数を出す

いちばん下に、人数と合計の行を足します。`</table>` のすぐ上に書きます。

```xml
<tr class="font-bold h-28 bg-[{{ theme.total }}]">
  <td>人数</td>
  {{#each days as day}}
  <td type="formula-r1c1" class="text-center">=COUNT(R[-{{ staff.length }}]C:R[-1]C)</td>
  {{/each}}
  <td class="text-right">合計</td>
  <td type="formula-r1c1" class="text-center">=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
  <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
</tr>
```

`COUNT` は、数の入ったセルを数えます。`staff.length` はバイトの人数なので、上に並んだ全員分を数えます。

### 誰もいない日を赤くする

2/4(木) の人数が、0 になっています。見落とすと大変なので、赤くしましょう。段階4と同じように、上の `<head>` の、`</head>` のすぐ上に条件を足します。

```xml
<condition name="nobody">
  <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
  <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
</condition>
```

`match="0"` は、「値が 0 なら」という意味です。定休日も人数は 0 ですが、灰色を先に書いているので、赤くなりません。

人数のセルに、`condition="nobody"` を足します。

```xml
<td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R[-{{ staff.length }}]C:R[-1]C)</td>
```

2/4 だけが赤くなりました。「シフト」シートのここまでのコードは、次のようになります。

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
        <td class="text-center" rule="hours" condition="working">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
        {{/each}}
        <td format='#,##0"円"'>{{ person.wage }}</td>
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

## 段階6: 給料を隠して印刷する {#step6}

### まず、知っているやり方で

シフト表を店の壁に貼りましょう。「シフト」シートで Ctrl+P を押すと、印刷プレビューが出ます。

### 困ったこと

**全員の時給と給料が、丸見えです。** 印刷の前に列を隠しておく方法もありますが、一度でも忘れたら大変です。

### 解決: 印刷する範囲を決めておく

「シフト」シートの `<head>` の中、`<column …/>` のすぐ下に、次の行を足します。

```xml
<print area="A1:H{{ staff.length + 3 }}" />
```

`area` は、印刷する範囲です。バイトが3人なら `A1:H6` になります。6 は、人数の 3 に、題名から見出しまでの3行を足したものです。

作り直して Ctrl+P を押すと、名前と日付の表だけになり、時給と給料が消えました。

紙にきれいに収まるように、向きなども決めます。さっきの行を、次のコードに置き換えます。

```xml
<print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
  <footer>
    <center>変更したいときは、オーナーに声をかけてください</center>
  </footer>
</print>
```

| 書いたもの | 意味 |
|---|---|
| `orientation="landscape"` / `paper="a4"` | 横向き / A4 |
| `fit-width="1"` | 横を1ページに収める |
| `center="horizontal"` | 紙の横の中央に置く |
| `<footer>` | 紙の下に出す文字 |

`H` は、7日分の最後の列です。YAML の `end` を変えて日数が変わったら、`H` も最後の日付の列に直します（14日分なら `O`）。

> [!WARNING]
> 隠れるのは、印刷のときだけです。ブックをそのまま渡すと、給料も見えます。

**シフト表のできあがりです。** 次は、売上とバイト代から[利益を出します](/guide/07-cafe-profit)。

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
        <td format='#,##0"円"'>{{ item.price }}</td>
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
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td format='#,##0"円"'>{{ item.cost }}</td>
        <td class="text-center">{{ item.sold }}</td>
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
        <td class="text-center" rule="hours" condition="working">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
        {{/each}}
        <td format='#,##0"円"'>{{ person.wage }}</td>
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
