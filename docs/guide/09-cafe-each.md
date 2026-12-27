---
outline: 2
---

# 9. くり返す

初心者編 ●●●●●●● ・ **中級者編 ●●○○** ・ 上級者編 ○○○

商品を4つ、バイトを3人に増やします。その前に、同じ形の行を何度も書かなくてすむ書き方を覚えましょう。

## 日付をくり返す {#step1}

「シフト」シートの日付の見出しは、7行とも同じ形で、違うのは日付だけです。

違う所だけを並べて、`days` という名前を付けます。`{{const closed = 4}}` のすぐ下に書いてください。

```xml
{{const shop = 'ねこのひるねカフェ'}}
{{const closed = 4}}
{{const days = [ // [!code ++]
  '2027-02-01', // [!code ++]
  '2027-02-02', // [!code ++]
  '2027-02-03', // [!code ++]
  '2027-02-04', // [!code ++]
  '2027-02-05', // [!code ++]
  '2027-02-06', // [!code ++]
  '2027-02-07' // [!code ++]
]}} // [!code ++]
{{const latte_price = 450}}
```

`[` と `]` で囲んで、値を `,` で区切ったものを、**配列**といいます。1つの名前に、値をいくつも入れられます。

日付の見出し7行を消して、代わりに3行を書きます。

```xml
<sheet name="シフト" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <tr class="t-head">
      <th>名前</th>
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-01</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-02</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-03</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-04</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-05</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-06</th> // [!code --]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">2027-02-07</th> // [!code --]
      {{#each days as day}} // [!code ++]
      <th type="date" format="m/d([$-411]aaa)" condition="closed">{{ day }}</th> // [!code ++]
      {{/each}} // [!code ++]
      <th>時給</th><th>時間</th><th>給料</th>
```

`{{#each days as day}}` から `{{/each}}` までを、**ブロック**といいます。この中が、日付の数だけくり返されます。`day` には、1回目は `2027-02-01`、2回目は `2027-02-02` と、順番に値が入ります。

いちばん下の、人数の7つのセルも、くり返しにできます。

```xml
<sheet name="シフト" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <!-- … -->
    <tr class="t-total">
      <td>人数</td>
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code --]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code --]
      {{#each days as day}} // [!code ++]
      <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td> // [!code ++]
      {{/each}} // [!code ++]
      <td class="text-right">合計</td>
```

作ってみると、前と同じシフト表ができます。`days` を好きな週の日付に変えると、曜日も、定休日の灰色もついてきます。

## 商品をくり返す {#step2}

次は、メニューの商品です。1つの商品には、写真、名前、値段の3つの値があります。このようなときは、`{` と `}` で1つにまとめます。`days` の `]}}` のすぐ下に、次のコードを足してください。商品を4つに増やしています。

```xml
  '2027-02-06',
  '2027-02-07'
]}}
{{const menu = [ // [!code ++]
  {name: 'カフェラテ', photo: 'images/latte.jpg', price: 450}, // [!code ++]
  {name: 'ホットココア', photo: 'images/cocoa.jpg', price: 480}, // [!code ++]
  {name: 'いちごのパンケーキ', photo: 'images/pancake.jpg', price: 620}, // [!code ++]
  {name: 'たまごマフィン', photo: 'images/muffin.jpg', price: 550} // [!code ++]
]}} // [!code ++]
{{const latte_price = 450}}
```

`{name: …, photo: …, price: …}` のように、`名前: 値` を `,` で区切ってまとめたものを、**オブジェクト**といいます。`menu` は、オブジェクトを4つ並べた配列です。

「メニュー」シートの、商品の `<tr>` を2行とも消して、くり返しに変えます。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <tr class="t-head"><th>写真</th><th>商品</th><th>値段</th></tr>
    <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>{{ latte_price }}</td></tr> // [!code --]
    <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>{{ cocoa_price }}</td></tr> // [!code --]
    {{#each menu as item}} // [!code ++]
    <tr> // [!code ++]
      <td><img src="{{ item.photo }}" height="3.3"/></td> // [!code ++]
      <td>{{ item.name }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code ++]
    </tr> // [!code ++]
    {{/each}} // [!code ++]
  </table>
```

`item` は「今、順番が来ている商品」です。`{{ item.name }}` で、その商品の名前が出ます。

4つの商品が並びました。行の形は、1回しか書いていません。`menu` の行を入れ替えたり、5つ目の商品を足したりしてみてください。

## 売上でも同じ商品を使う {#step3}

`menu` は、ほかのシートでも使えます。売上には原価と売れた数も要るので、それぞれの商品の最後に、`cost` と `sold` を足します。

```xml
]}}
{{const menu = [
  {name: 'カフェラテ', photo: 'images/latte.jpg', price: 450}, // [!code --]
  {name: 'ホットココア', photo: 'images/cocoa.jpg', price: 480}, // [!code --]
  {name: 'いちごのパンケーキ', photo: 'images/pancake.jpg', price: 620}, // [!code --]
  {name: 'たまごマフィン', photo: 'images/muffin.jpg', price: 550} // [!code --]
  {name: 'カフェラテ', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80}, // [!code ++]
  {name: 'ホットココア', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45}, // [!code ++]
  {name: 'いちごのパンケーキ', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50}, // [!code ++]
  {name: 'たまごマフィン', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40} // [!code ++]
]}}
```

「売上」シートでも、カフェラテとホットココアの `<tr>` を2つとも消して、くり返しに変えます。

```xml
<sheet name="売上" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <tr class="t-head">
      <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
    </tr>
    <tr class="h-24"> // [!code --]
      <td>カフェラテ</td> // [!code --]
      <td format='#,##0"円"'>{{ latte_price }}</td> // [!code --]
      <td format='#,##0"円"'>120</td> // [!code --]
      <td class="text-center">80</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td> // [!code --]
    </tr> // [!code --]
    <tr class="h-24"> // [!code --]
      <td>ホットココア</td> // [!code --]
      <td format='#,##0"円"'>{{ cocoa_price }}</td> // [!code --]
      <td format='#,##0"円"'>140</td> // [!code --]
      <td class="text-center">45</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td> // [!code --]
    </tr> // [!code --]
    {{#each menu as item}} // [!code ++]
    <tr class="h-24"> // [!code ++]
      <td>{{ item.name }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.cost }}</td> // [!code ++]
      <td class="text-center">{{ item.sold }}</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td> // [!code ++]
    </tr> // [!code ++]
    {{/each}} // [!code ++]
    <tr class="t-total">
```

4つの商品が並び、売上の合計は 110,600円になりました。合計の式と、利益シートで使っている名前は、行が増えてもそのまま使えます。

値段は `menu` に書いたので、8章で作った `latte_price` と `cocoa_price` の2行は、もう使いません。消しておきます。

```xml
  {name: 'たまごマフィン', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40}
]}}
{{const latte_price = 450}} // [!code --]
{{const cocoa_price = 480}} // [!code --]
<head>
```

## バイトをくり返す {#step4}

バイトも、`staff` という配列にまとめます。日曜に働く、あおいも加えましょう。`menu` の `]}}` のすぐ下に書きます。

```xml
  {name: 'たまごマフィン', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40}
]}}
{{const staff = [ // [!code ++]
  {name: 'ひなた', wage: 1100, hours: [4, '', '', '', 4, '', '']}, // [!code ++]
  {name: 'みなと', wage: 1150, hours: ['', 6, '', '', '', 8, '']}, // [!code ++]
  {name: 'あおい', wage: 1200, hours: ['', '', '', '', '', '', 8]} // [!code ++]
]}} // [!code ++]
<head>
```

`wage` は時給、`hours` は月曜から日曜までの時間です。オブジェクトの中にも、このように配列を入れられます。`''` は、働かない日です。

「シフト」シートの、ひなたとみなとの `<tr>` を2つとも消して、くり返しに変えます。

```xml
<sheet name="シフト" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <tr class="t-head">
      <!-- … -->
      <th>時給</th><th>時間</th><th>給料</th>
    </tr>
    <tr class="h-24"> // [!code --]
      <td>ひなた</td> // [!code --]
      <td class="text-center" rule="hours" condition="working">4</td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working">4</td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td format='#,##0"円"'>1100</td> // [!code --]
      <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td> // [!code --]
    </tr> // [!code --]
    <tr class="h-24"> // [!code --]
      <td>みなと</td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working">6</td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td class="text-center" rule="hours" condition="working">8</td> // [!code --]
      <td class="text-center" rule="hours" condition="working"></td> // [!code --]
      <td format='#,##0"円"'>1150</td> // [!code --]
      <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td> // [!code --]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td> // [!code --]
    </tr> // [!code --]
    {{#each staff as person}} // [!code ++]
    <tr class="h-24"> // [!code ++]
      <td>{{ person.name }}</td> // [!code ++]
      {{#each person.hours as hour}} // [!code ++]
      <td class="text-center" rule="hours" condition="working">{{ hour }}</td> // [!code ++]
      {{/each}} // [!code ++]
      <td format='#,##0"円"'>{{ person.wage }}</td> // [!code ++]
      <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td> // [!code ++]
      <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td> // [!code ++]
    </tr> // [!code ++]
    {{/each}} // [!code ++]
    <tr class="t-total">
```

くり返しの中に、もう1つくり返しがあります。外側で1人ずつ、内側でその人の時間を1日ずつ、順番に書いています。

バイトが増えたので、印刷する範囲も広げます。`{{ staff.length }}` と書くと、`staff` の数、つまり 3 になります。題名から見出しまでの3行を足せば、最後の人の行です。「シフト」シートの `<print>` の `area` を、次のように変えます。

```xml
<sheet name="シフト" class="tab-[--main]">
  <head>
    <!-- … -->
    <column address="J" width="10"/>
    <column address="K" width="12"/>
    <print area="A1:H5" orientation="landscape" paper="a4" fit-width="1" center="horizontal"> // [!code --]
    <print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal"> // [!code ++]
      <footer>
```

あおいの行が増えて、2/7(日) の赤が消えました。利益は 41,200円です。Ctrl+P で見ると、3人とも印刷されます。

## 「ひとこと」の列を足す {#step5}

最後に、メニューに「ひとこと」の列を足します。ここまでの書き方だけで作れるので、先に自分でやってみるのもおすすめです。直すのは、次の3か所です。

- `menu` の商品に、`note` を足す。
- 「メニュー」シートの見出しに `<th>` を、商品の行に `<td>` を足す。
- 列が4つになるので、題名の `colspan` と、列の幅を直す。

`menu` は、こう変わります。

```xml
]}}
{{const menu = [
  {name: 'カフェラテ', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80}, // [!code --]
  {name: 'ホットココア', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45}, // [!code --]
  {name: 'いちごのパンケーキ', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50}, // [!code --]
  {name: 'たまごマフィン', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40} // [!code --]
  {name: 'カフェラテ', note: 'ミルクの泡に、葉っぱの模様を描いて', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80}, // [!code ++]
  {name: 'ホットココア', note: 'ふわふわのクリームをたっぷりのせて', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45}, // [!code ++]
  {name: 'いちごのパンケーキ', note: '焼きたてに、いちごとシロップをかけて', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50}, // [!code ++]
  {name: 'たまごマフィン', note: '卵とハムをはさんだ、朝の人気もの', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40} // [!code ++]
]}}
```

「メニュー」シートは、こう変わります。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <head>
    <column address="A" width="24"/>
    <column address="B" width="24"/>
    <column address="C" width="12"/> // [!code --]
    <column address="C" width="42"/> // [!code ++]
    <column address="D" width="12"/> // [!code ++]
  </head>
  <cell address="A1" colspan="3" class="t-title">{{ shop }}　メニュー</cell> // [!code --]
  <cell address="A1" colspan="4" class="t-title">{{ shop }}　メニュー</cell> // [!code ++]
  <table address="A3" class="t-table">
    <tr class="t-head"><th>写真</th><th>商品</th><th>値段</th></tr> // [!code --]
    <tr class="t-head"><th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th></tr> // [!code ++]
    {{#each menu as item}}
    <tr>
      <td><img src="{{ item.photo }}" height="3.3"/></td>
      <td>{{ item.name }}</td>
      <td>{{ item.note }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.price }}</td>
```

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
