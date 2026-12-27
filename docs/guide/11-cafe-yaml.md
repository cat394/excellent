---
outline: 2
---

# 11. 値を YAML に分ける

ここまでで、店のブックを作るコードがそろいました。ただ、売れた数やシフトは毎週変わります。スタッフにも直してもらいたいところですが、今のままだと、`カフェ.xml` を開いて、たくさんのタグの中から値を探してもらうことになります。うっかりタグを消すと、ブックが作れなくなります。

そこで、変える値だけを、**YAML** という別のファイルに分けます。

| ファイル | 書いてあるもの | 直す人 |
|---|---|---|
| `ねこのひるねカフェ.yaml` | 店名、商品、シフト、店の色などの値 | スタッフみんな |
| `カフェ.xml` | 表の形、計算、印刷の設定 | XML が分かる人 |

2つに分けると、次のことができるようになります。

- **XML を知らない人でも使えます。** YAML に値を書くだけでブックができます。`カフェ.xml` は開かないので、表の形や計算を壊す心配がありません。
- **1つの XML を、何度も使えます。** 値の違う YAML をもう1つ作れば、同じ `カフェ.xml` から、別の店のブックができます。これは[次の章](/guide/12-cafe-second)で試します。

それでは、`カフェ.xml` の `{{const}}` に書いた値を、少しずつ YAML に移していきましょう。

## 店名を移す {#step1}

メモ帳で新しいファイルを作り、次の3行を貼り付けて、`練習` フォルダーに `ねこのひるねカフェ.yaml` という名前で保存します。ファイルの種類と文字コードは、`カフェ.xml` のときと同じです。

```yaml
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
```

YAML には、`名前: 値` を1行に1つ書きます。`:` の後ろには、半角スペースを1つ入れます。`#` から後ろは、メモです。

- `template` は、どの XML を使うかです。
- `shop` は、`{{const shop = …}}` と同じものです。文字を `'` で囲まなくてもかまいません。

`shop` は YAML に移ったので、`カフェ.xml` から次の1行を消します。

```xml
<!-- カフェ.xml -->
<book>
  {{const shop = 'ねこのひるねカフェ'}} // [!code --]
  {{const closed = 4}}
```

「ブックを作る」を押して、**`ねこのひるねカフェ.yaml` のほうを選びます。** `ねこのひるねカフェ.xlsx` ができて、題名に店名が出ます。`{{ shop }}` と書いた所は、そのままで動きます。

## 商品を移す {#step2}

9章の配列は、YAML ではこう書きます。

```xml
{{const menu = [
  {name: 'カフェラテ', price: 450},
  {name: 'ホットココア', price: 480}
]}}
```

```yaml
menu:
  - name: カフェラテ
    price: 450
  - name: ホットココア
    price: 480
```

`-` が、1つの商品の始まりです。同じ商品の値は、書き始めを縦にそろえます。行の始めのすき間は、半角スペースで作ります。タブは使えません。

`ねこのひるねカフェ.yaml` のいちばん下に、`menu` を足します。

```yaml
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
menu: # [!code ++]
  - name: カフェラテ # [!code ++]
    note: ミルクの泡に、葉っぱの模様を描いて # [!code ++]
    photo: images/latte.jpg # [!code ++]
    price: 450 # [!code ++]
    cost: 120 # [!code ++]
    sold: 80 # [!code ++]
  - name: ホットココア # [!code ++]
    note: ふわふわのクリームをたっぷりのせて # [!code ++]
    photo: images/cocoa.jpg # [!code ++]
    price: 480 # [!code ++]
    cost: 140 # [!code ++]
    sold: 45 # [!code ++]
  - name: いちごのパンケーキ # [!code ++]
    note: 焼きたてに、いちごとシロップをかけて # [!code ++]
    photo: images/pancake.jpg # [!code ++]
    price: 620 # [!code ++]
    cost: 220 # [!code ++]
    sold: 50 # [!code ++]
    recommend: true # [!code ++]
  - name: たまごマフィン # [!code ++]
    note: 卵とハムをはさんだ、朝の人気もの # [!code ++]
    photo: images/muffin.jpg # [!code ++]
    price: 550 # [!code ++]
    cost: 200 # [!code ++]
    sold: 40 # [!code ++]
```

`カフェ.xml` からは、`{{const menu = [` から `]}}` までを消します。シートは、どこも直さなくて大丈夫です。

```xml
{{const days = [
  <!-- … -->
  '2027-02-07'
]}}
{{const menu = [ // [!code --]
  {name: 'カフェラテ', note: 'ミルクの泡に、葉っぱの模様を描いて', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80}, // [!code --]
  {name: 'ホットココア', note: 'ふわふわのクリームをたっぷりのせて', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45}, // [!code --]
  {name: 'いちごのパンケーキ', note: '焼きたてに、いちごとシロップをかけて', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50, recommend: true}, // [!code --]
  {name: 'たまごマフィン', note: '卵とハムをはさんだ、朝の人気もの', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40} // [!code --]
]}} // [!code --]
{{const staff = [
```

## 残りの値を移す {#step3}

定休日、日付、バイトも移します。YAML のいちばん下に足してください。

```yaml
    price: 550
    cost: 200
    sold: 40
closed: 4 # [!code ++]
days: # [!code ++]
  - 2027-02-01 # [!code ++]
  - 2027-02-02 # [!code ++]
  - 2027-02-03 # [!code ++]
  - 2027-02-04 # [!code ++]
  - 2027-02-05 # [!code ++]
  - 2027-02-06 # [!code ++]
  - 2027-02-07 # [!code ++]
staff: # [!code ++]
  - name: ひなた # [!code ++]
    wage: 1100 # [!code ++]
    hours: # [!code ++]
      - 4 # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - 4 # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
  - name: みなと # [!code ++]
    wage: 1150 # [!code ++]
    hours: # [!code ++]
      - "" # [!code ++]
      - 6 # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - 8 # [!code ++]
      - "" # [!code ++]
  - name: あおい # [!code ++]
    wage: 1200 # [!code ++]
    hours: # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - 8 # [!code ++]
```

`days` や `hours` のように値だけを並べるときは、`-` の後ろにそのまま値を書きます。`""` は、働かない日です。

`カフェ.xml` から、`closed`、`days`、`staff` の `{{const}}` を消します。`<book>` のすぐ下が、`<head>` になります。

```xml
<!-- カフェ.xml -->
<book>
  {{const closed = 4}} // [!code --]
  {{const days = [ // [!code --]
    '2027-02-01', // [!code --]
    '2027-02-02', // [!code --]
    '2027-02-03', // [!code --]
    '2027-02-04', // [!code --]
    '2027-02-05', // [!code --]
    '2027-02-06', // [!code --]
    '2027-02-07' // [!code --]
  ]}} // [!code --]
  {{const staff = [ // [!code --]
    {name: 'ひなた', wage: 1100, hours: [4, '', '', '', 4, '', '']}, // [!code --]
    {name: 'みなと', wage: 1150, hours: ['', 6, '', '', '', 8, '']}, // [!code --]
    {name: 'あおい', wage: 1200, hours: ['', '', '', '', '', '', 8]} // [!code --]
  ]}} // [!code --]
  <head>
```

## 店の色を移す {#step4}

色も YAML で決められるようにしましょう。`shop` のすぐ下に足します。`#` から後ろはメモとみなされるので、色は `"` で囲みます。

```yaml
template: カフェ.xml
shop: ねこのひるねカフェ
theme: # [!code ++]
  main: "#6F4E37" # [!code ++]
  light: "#FBF3E4" # [!code ++]
  line: "#D7BFA6" # [!code ++]
  total: "#EAD7BF" # [!code ++]
  accent: "#FAD4D8" # [!code ++]
menu:
```

`カフェ.xml` の5つの `<var>` は、次のように変えます。`theme.main` は、「`theme` の中の `main`」です。

```xml
<book>
  <head>
    <var name="--main" value="#6F4E37" /> // [!code --]
    <var name="--light" value="#FBF3E4" /> // [!code --]
    <var name="--line" value="#D7BFA6" /> // [!code --]
    <var name="--total" value="#EAD7BF" /> // [!code --]
    <var name="--accent" value="#FAD4D8" /> // [!code --]
    <var name="--main" value="{{ theme.main }}" /> // [!code ++]
    <var name="--light" value="{{ theme.light }}" /> // [!code ++]
    <var name="--line" value="{{ theme.line }}" /> // [!code ++]
    <var name="--total" value="{{ theme.total }}" /> // [!code ++]
    <var name="--accent" value="{{ theme.accent }}" /> // [!code ++]
    <class name="t-title" value="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]" />
```

これで、よく変わる値は、全部 YAML に移りました。

::: details ねこのひるねカフェ.yaml の全体（11章まで）
```yaml
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
theme:
  main: "#6F4E37"
  light: "#FBF3E4"
  line: "#D7BFA6"
  total: "#EAD7BF"
  accent: "#FAD4D8"
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450
    cost: 120
    sold: 80
  - name: ホットココア
    note: ふわふわのクリームをたっぷりのせて
    photo: images/cocoa.jpg
    price: 480
    cost: 140
    sold: 45
  - name: いちごのパンケーキ
    note: 焼きたてに、いちごとシロップをかけて
    photo: images/pancake.jpg
    price: 620
    cost: 220
    sold: 50
    recommend: true
  - name: たまごマフィン
    note: 卵とハムをはさんだ、朝の人気もの
    photo: images/muffin.jpg
    price: 550
    cost: 200
    sold: 40
closed: 4
days:
  - 2027-02-01
  - 2027-02-02
  - 2027-02-03
  - 2027-02-04
  - 2027-02-05
  - 2027-02-06
  - 2027-02-07
staff:
  - name: ひなた
    wage: 1100
    hours:
      - 4
      - ""
      - ""
      - ""
      - 4
      - ""
      - ""
  - name: みなと
    wage: 1150
    hours:
      - ""
      - 6
      - ""
      - ""
      - ""
      - 8
      - ""
  - name: あおい
    wage: 1200
    hours:
      - ""
      - ""
      - ""
      - ""
      - ""
      - ""
      - 8
```
:::

## スタッフになって直してみる {#staff}

YAML だけで直せるかを、試してみましょう。`カフェ.xml` は閉じておきます。

カフェラテが、80杯ではなく100杯売れていました。`ねこのひるねカフェ.yaml` の数を直します。

```yaml
menu:
  - name: カフェラテ
    # …
    price: 450
    cost: 120
    sold: 80 # [!code --]
    sold: 100 # [!code ++]
  - name: ホットココア
```

「ブックを作る」で `ねこのひるねカフェ.yaml` を選ぶと、次のように変わります。

| | 直す前 | 直した後 |
|---|---|---|
| 売上の合計 | 110,600円 | 119,600円 |
| 材料費の合計 | 34,900円 | 37,300円 |
| 利益 | 41,200円 | 47,800円 |

直したのは、1つの数だけです。表の形も、計算も、色も、`カフェ.xml` に書いたとおりに出ます。確かめたら、80 に戻しておきます。

商品を足すときは、`menu` の中の1つの商品をまるごとコピーして、値を書き換えてください。

`{{const}}` と YAML は、一緒に使ってもかまいません。よく変わる値は YAML に、「未着手・対応中・完了」のような変わらない短い配列は `{{const}}` に書くと、使いやすくなります。

次は、同じ `カフェ.xml` を使って、[2号店のブックを作ります](/guide/12-cafe-second)。

## ここまでのコード {#full}

`ねこのひるねカフェ.yaml` の全体は、[「店の色を移す」の最後](#step4)にあります。

::: details カフェ.xml の全体（11章まで）
```xml
<!-- カフェ.xml -->
<book>
  <head>
    <var name="--main" value="{{ theme.main }}" />
    <var name="--light" value="{{ theme.light }}" />
    <var name="--line" value="{{ theme.line }}" />
    <var name="--total" value="{{ theme.total }}" />
    <var name="--accent" value="{{ theme.accent }}" />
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
      <tr class="{{ item.recommend ? 'font-bold bg-[--accent]' : '' }}">
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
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
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[--light]' : '' }}">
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
