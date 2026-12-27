---
outline: 2
---

# 11. 値を YAML に分ける

初心者編 ●●●●●●● ・ **中級者編 ●●●●** ・ 上級者編 ○○○

これまで `{{const}}` に書いてきた値を、別のファイルに移します。新しいことは、ほとんどありません。

## 段階1: 店名を移す {#step1}

### 困ったこと

`カフェ.xml` の上のほうを見てみましょう。店名、商品、バイト、シフトのような**毎週変わる値**と、表の形や色のような**ほとんど変わらないもの**が、同じファイルに入っています。

- 売れた数を直すだけでも、たくさんのタグが書かれたファイルを開きます。
- `'` や `}` を1文字消してしまうと、ブックが作れません。
- 先週のブックも残したいときは、`カフェ.xml` を丸ごとコピーします。表の形を直したくなったら、コピーした分も全部直します。

### 解決: 変わる値だけを、別のファイルに書く

メモ帳で新しいファイルを作り、次の3行を貼り付けて、`練習` フォルダーに `ねこのひるねカフェ.yaml` という名前で保存します。ファイルの種類と文字コードは、`カフェ.xml` のときと同じです。

```yaml
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
```

これを YAML といいます。`名前: 値` を、1行に1つ書きます。`:` の後ろには、半角スペースを1つ入れます。`#` から後ろは、メモです。

- `template` は、どの XML を使うかです。
- `shop` は、`{{const shop = …}}` と同じものです。文字を `'` で囲まなくてもかまいません。

`カフェ.xml` からは、次の1行を消します。

```xml
{{const shop = 'ねこのひるねカフェ'}}
```

「ブックを作る」を押します。**ここからは、`カフェ.xml` ではなく、`ねこのひるねカフェ.yaml` のほうを選びます。** `ねこのひるねカフェ.xlsx` ができて、題名に店名が出ます。

`{{ shop }}` は、1文字も直していません。`shop` の値が、XML から YAML に引っ越しただけだからです。

### 遊んでみる

YAML の `shop` を、好きな店名に変えて作ってみてください。

## 段階2: 商品を移す {#step2}

9章の配列も、YAML に書けます。見比べてみましょう。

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

書いてあることは、同じです。

- `-` が、1つの商品の始まりです。`[ ]`、`{ }`、`,`、`'` は要りません。
- 1つの商品の値は、書き始めを縦にそろえます。行の始めのすき間は、半角スペースで作ります。タブは使えません。

`ねこのひるねカフェ.yaml` を、次のコードに置き換えます。

```yaml {4-29}
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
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
```

`カフェ.xml` から、`{{const menu = [` から `]}}` までを消します。**シートは、どこも直しません。** 作ってみると、前と同じブックができます。

## 段階3: 残りの値を移す {#step3}

定休日、日付、バイトも、同じように移します。YAML のいちばん下に、次のコードを足します。

```yaml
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

値が1つだけの配列（`days` や `hours`）は、`-` の後ろに、そのまま値を書きます。`""` は、何も入れない日です。

`カフェ.xml` から、`closed`、`days`、`staff` の `{{const}}` を消します。`<book>` のすぐ下が、`<head>` になりました。

## 段階4: 店の色を移す {#step4}

店の色も、YAML で決められるようにします。`shop` のすぐ下に足します。

```yaml
theme:
  main: "#6F4E37"
  light: "#FBF3E4"
  line: "#D7BFA6"
  total: "#EAD7BF"
  accent: "#FAD4D8"
```

色は、`"` で囲みます。`#` から後ろは、メモとみなされるからです。

`カフェ.xml` の5つの `<var>` を、次のように変えます。

```xml
<var name="--main" value="{{ theme.main }}" />
<var name="--light" value="{{ theme.light }}" />
<var name="--line" value="{{ theme.line }}" />
<var name="--total" value="{{ theme.total }}" />
<var name="--accent" value="{{ theme.accent }}" />
```

`theme.main` は、「`theme` の中の `main`」です。`item.name` と、同じ読み方です。

**これで、`カフェ.xml` には「形」だけ、YAML には「変わる値」だけが入りました。**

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

## 店を着せ替える {#theme}

YAML の `theme:` から始まる6行を貼り替えるだけで、店の色が変わります。

**抹茶カフェ**

```yaml
theme:
  main: "#4B7F52"
  light: "#F1F7EC"
  line: "#B9D1B4"
  total: "#D8E8CF"
  accent: "#FFF0B8"
```

**いちごのカフェ**

```yaml
theme:
  main: "#B5495B"
  light: "#FDF1F3"
  line: "#E8BFC6"
  total: "#F7DADF"
  accent: "#FFF3B0"
```

**海辺のカフェ**

```yaml
theme:
  main: "#2F6690"
  light: "#EEF5FA"
  line: "#B0CCDF"
  total: "#D3E5F0"
  accent: "#FFE3C2"
```

## 中級者編はここまで {#done}

**商品を足すのも、店の色を変えるのも、YAML を直すだけになりました。** `カフェ.xml` を知らない人にも、YAML だけを渡せば、値を直してもらえます。

| 章 | できるようになったこと |
|---|---|
| 8. 名前を付けて使い回す | `{{const}}` で、値を1か所で決める |
| 9. くり返す | 配列とオブジェクトを、`{{#each}}` で並べる |
| 10. 条件で変える | `{{#if}}` と `? :` で、行によって変える |
| 11. 値を YAML に分ける | 変わる値と、変わらない形を分ける |

`{{const}}` と YAML は、どちらか1つに決めなくてもかまいません。変わる値は YAML に、「未着手・対応中・完了」のような変わらない短い配列は `{{const}}` に書くと、使いやすくなります。

上級者編では、excellent に用意されている**関数**を使って、もっと楽をします。まずは、[日付を並べる](/guide/12-cafe-dates)ところからです。

## ここまでのコード {#full}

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
