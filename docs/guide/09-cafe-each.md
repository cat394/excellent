---
outline: 2
---

# 9. くり返す

初心者編 ●●●●●●● ・ **中級者編 ●●○○** ・ 上級者編 ○○○

商品を4つ、バイトを3人に増やします。増えても困らないように、同じ形の行は1回だけ書いて、くり返します。

## 段階1: 日付をくり返す {#step1}

### 困ったこと

「シフト」シートの日付の見出しを、「2/1(月)」から「2/1」に変えたくなったとします。`format` は、**7か所にあります。** 7つの行をよく見ると、違うのは日付だけで、あとは全部同じです。

### 解決: 違う所だけを並べて、同じ所はくり返す

まず、7つの日付を並べて、`days` という名前を付けます。`{{const closed = 4}}` のすぐ下に書きます。

```xml
{{const days = [
  '2027-02-01',
  '2027-02-02',
  '2027-02-03',
  '2027-02-04',
  '2027-02-05',
  '2027-02-06',
  '2027-02-07'
]}}
```

`[` と `]` で囲んで、値を `,` で区切ったものを、**配列**といいます。1つの名前に、値をいくつも入れられます。

次に、日付の見出し7行を、次の3行に置き換えます。

```xml
{{#each days as day}}
<th type="date" format="m/d([$-411]aaa)" condition="closed">{{ day }}</th>
{{/each}}
```

`{{#each days as day}}` から `{{/each}}` までが、`days` の値の数だけくり返されます。

| | `{{ day }}` |
|---|---|
| 1回目 | 2027-02-01 |
| 2回目 | 2027-02-02 |
| … | … |
| 7回目 | 2027-02-07 |

`day` は、「今、順番が来ている値」に付けた名前です。

作ってみると、前と同じ見出しが並びます。`format` は、1か所だけになりました。

いちばん下の、人数の7つのセルも、くり返しにできます。こちらは7つとも同じなので、`{{ day }}` は使いません。

```xml
{{#each days as day}}
<td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
{{/each}}
```

### 遊んでみる

`days` の日付を、好きな週に変えてみてください。曜日も、定休日の灰色も、ついてきます。

## 段階2: 商品をくり返す {#step2}

### 困ったこと

「メニュー」シートの商品の行も、同じ形です。でも、違う所が**写真、名前、値段の3つ**あります。値を1つずつ並べる配列では、どれが名前で、どれが値段か分かりません。

### 解決: 商品ごとに、名前を付けてまとめる

`days` の `]}}` のすぐ下に、次のコードを足します。いちごのパンケーキとたまごマフィンも、ここで増やしておきます。

```xml
{{const menu = [
  {name: 'カフェラテ', photo: 'images/latte.jpg', price: 450},
  {name: 'ホットココア', photo: 'images/cocoa.jpg', price: 480},
  {name: 'いちごのパンケーキ', photo: 'images/pancake.jpg', price: 620},
  {name: 'たまごマフィン', photo: 'images/muffin.jpg', price: 550}
]}}
```

`{` と `}` で囲んだものを、**オブジェクト**といいます。`名前: 値` を `,` で区切って、1つの商品の値をまとめます。`menu` は、オブジェクトを4つ並べた配列です。

「メニュー」シートの、商品の `<tr>` を2行とも消して、次のコードに置き換えます。

```xml
{{#each menu as item}}
<tr>
  <td><img src="{{ item.photo }}" height="3.3"/></td>
  <td>{{ item.name }}</td>
  <td format='#,##0"円"'>{{ item.price }}</td>
</tr>
{{/each}}
```

`item` は「今、順番が来ている商品」です。`item.name` は、「その商品の `name`」と読みます。

| | `{{ item.name }}` | `{{ item.price }}` |
|---|---|---|
| 1回目 | カフェラテ | 450 |
| 2回目 | ホットココア | 480 |
| 3回目 | いちごのパンケーキ | 620 |
| 4回目 | たまごマフィン | 550 |

4つの商品が並びました。**行は、1つ分しか書いていません。**

### 遊んでみる

- 5つ目の商品を足す。`{name: …}` を1行書いて、前の行の終わりに `,` を付けます。
- 商品の順番を入れ替える。

## 段階3: 同じ商品を、売上でも使う {#step3}

「売上」シートには、まだ2つしか商品がありません。`menu` は、ほかのシートでも使えます。

売上には、原価と売れた数も要ります。`menu` に、`cost` と `sold` を足します。

```xml
{{const menu = [
  {name: 'カフェラテ', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80},
  {name: 'ホットココア', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45},
  {name: 'いちごのパンケーキ', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50},
  {name: 'たまごマフィン', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40}
]}}
```

「売上」シートの、商品の `<tr>` から `</tr>` までを2つとも消して、次のコードに置き換えます。

```xml
{{#each menu as item}}
<tr class="h-24">
  <td>{{ item.name }}</td>
  <td format='#,##0"円"'>{{ item.price }}</td>
  <td format='#,##0"円"'>{{ item.cost }}</td>
  <td class="text-center">{{ item.sold }}</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
</tr>
{{/each}}
```

売上に4つの商品が並び、合計は 110,600円になりました。4章と6章で、行が増えても困らない式と名前にしておいたので、合計も利益も、直さずにそのまま使えます。

値段は `menu` に書いたので、8章の `latte_price` と `cocoa_price` の2行は、もう要りません。消しておきます。

## 段階4: バイトをくり返す {#step4}

バイトの行も、`staff` という配列にまとめます。`menu` の `]}}` のすぐ下に書きます。

```xml
{{const staff = [
  {name: 'ひなた', wage: 1100, hours: [4, '', '', '', 4, '', '']},
  {name: 'みなと', wage: 1150, hours: ['', 6, '', '', '', 8, '']}
]}}
```

`wage` は時給です。`hours` は、月曜から日曜までの時間です。オブジェクトの中にも、このように配列を入れられます。`''` は、何も入れない日です。

「シフト」シートの、ひなたとみなとの `<tr>` から `</tr>` までを消して、次のコードに置き換えます。

```xml
{{#each staff as person}}
<tr class="h-24">
  <td>{{ person.name }}</td>
  {{#each person.hours as hour}}
  <td class="text-center" rule="hours" condition="working">{{ hour }}</td>
  {{/each}}
  <td format='#,##0"円"'>{{ person.wage }}</td>
  <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td>
  <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
</tr>
{{/each}}
```

くり返しの中に、もう1つくり返しがあります。外側で1人ずつ、内側でその人の時間を1日ずつ、順番に書いています。

作ってみると、前と同じ表になります。

### 3人目を足す

日曜に働く、あおいを足しましょう。みなとの行の終わりに `,` を付けて、その下に1行足します。

```xml
{name: 'あおい', wage: 1200, hours: ['', '', '', '', '', '', 8]}
```

3人目の行が増えて、赤かった 2/7 の人数が 1 になりました。利益は、41,200円です。

## 段階5: 人数に合わせて印刷する {#step5}

### 困ったこと

「シフト」シートで Ctrl+P を押すと、**あおいの行が印刷されません。** 印刷する範囲が `A1:H5` のままで、あおいは6行目にいるからです。

### 解決: 数を数えさせる

`{{ staff.length }}` は、`staff` の数です。今は 3 になります。`<print>` の `area` を、次のように変えます。

```xml
<print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
```

足している 3 は、題名から見出しまでの3行です。3人なら `A1:H6`、4人なら `A1:H7` になります。

## 段階6: 「ひとこと」の列を足す {#step6}

新しく覚えることは、ありません。「焼きたてに、いちごとシロップをかけて」のようなひとことを、メニューに足してみましょう。

自分でやってみたいときは、ここで止まって考えてみてください。ヒントは3つです。

1. `menu` の商品に、`note` を足します。
2. 「メニュー」シートの見出しに `<th>` を、商品の行に `<td>` を、1つずつ足します。
3. 列が4つになるので、題名の `colspan` と、列の幅も直します。

答えは、次のとおりです。

```xml
{{const menu = [
  {name: 'カフェラテ', note: 'ミルクの泡に、葉っぱの模様を描いて', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80},
  {name: 'ホットココア', note: 'ふわふわのクリームをたっぷりのせて', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45},
  {name: 'いちごのパンケーキ', note: '焼きたてに、いちごとシロップをかけて', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50},
  {name: 'たまごマフィン', note: '卵とハムをはさんだ、朝の人気もの', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40}
]}}
```

```xml {5-6,8,10,15}
  <sheet name="メニュー" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="t-title">{{ shop }}　メニュー</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th></tr>
      {{#each menu as item}}
      <tr>
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
```

### 遊んでみる

自分の写真と商品で、`menu` を作ってみてください。もう、シートのほうは触りません。

## この章はここまで {#done}

| 困ったこと | 解決した書き方 |
|---|---|
| 同じ形を、値の数だけ書く | 配列 `[ ]` と `{{#each}}` |
| 1つの商品に、値がいくつもある | オブジェクト `{ }` と `{{ item.name }}` |
| 増えた分が、範囲に入らない | `{{ staff.length }}` |

次は、[おすすめの商品だけを目立たせます](/guide/10-cafe-if)。

## ここまでのコード {#full}

::: details カフェ.xml の全体（9章まで）
```xml
<!-- カフェ.xml -->
<book>
  {{const shop = 'ねこのひるねカフェ'}}
  {{const closed = 4}}
  {{const days = [
    '2027-02-01',
    '2027-02-02',
    '2027-02-03',
    '2027-02-04',
    '2027-02-05',
    '2027-02-06',
    '2027-02-07'
  ]}}
  {{const menu = [
    {name: 'カフェラテ', note: 'ミルクの泡に、葉っぱの模様を描いて', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80},
    {name: 'ホットココア', note: 'ふわふわのクリームをたっぷりのせて', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45},
    {name: 'いちごのパンケーキ', note: '焼きたてに、いちごとシロップをかけて', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50},
    {name: 'たまごマフィン', note: '卵とハムをはさんだ、朝の人気もの', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40}
  ]}}
  {{const staff = [
    {name: 'ひなた', wage: 1100, hours: [4, '', '', '', 4, '', '']},
    {name: 'みなと', wage: 1150, hours: ['', 6, '', '', '', 8, '']},
    {name: 'あおい', wage: 1200, hours: ['', '', '', '', '', '', 8]}
  ]}}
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
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="t-title">{{ shop }}　メニュー</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th></tr>
      {{#each menu as item}}
      <tr>
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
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
      {{#each menu as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td format='#,##0"円"'>{{ item.cost }}</td>
        <td class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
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
      <print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>変更したいときは、オーナーに声をかけてください</center>
        </footer>
      </print>
    </head>
    <cell address="A1" colspan="8" class="t-title">{{ shop }}　シフト表</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>名前</th>
        {{#each days as day}}
        <th type="date" format="m/d([$-411]aaa)" condition="closed">{{ day }}</th>
        {{/each}}
        <th>時給</th><th>時間</th><th>給料</th>
      </tr>
      {{#each staff as person}}
      <tr class="h-24">
        <td>{{ person.name }}</td>
        {{#each person.hours as hour}}
        <td class="text-center" rule="hours" condition="working">{{ hour }}</td>
        {{/each}}
        <td format='#,##0"円"'>{{ person.wage }}</td>
        <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="t-total">
        <td>人数</td>
        {{#each days as day}}
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        {{/each}}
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
