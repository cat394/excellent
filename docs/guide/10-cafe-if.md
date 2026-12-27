---
outline: 2
---

# 10. 条件で変える

初心者編 ●●●●●●● ・ **中級者編 ●●●○** ・ 上級者編 ○○○

くり返すと、どの行も同じ形になります。この章では、「おすすめの商品だけ」「1行おきに」のように、行によって変えます。

## 段階1: おすすめに ★ を付ける {#step1}

### まず、知っているやり方で

`menu` で、パンケーキの名前に ★ を付けてみます。

```xml
{name: '★ いちごのパンケーキ', …},
```

### 困ったこと

★ は出ました。でも、「売上」シートでも「★ いちごのパンケーキ」になってしまいました。★ が、商品の名前の一部になったからです。

### 解決: おすすめかどうかを書き、★ はメニューだけに出す

パンケーキの名前を元に戻して、代わりに、いちばん後ろに `recommend: true` を足します。`true` は、「はい」という意味です。

```xml
{{const menu = [
  {name: 'カフェラテ', note: 'ミルクの泡に、葉っぱの模様を描いて', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80},
  {name: 'ホットココア', note: 'ふわふわのクリームをたっぷりのせて', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45},
  {name: 'いちごのパンケーキ', note: '焼きたてに、いちごとシロップをかけて', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50, recommend: true},
  {name: 'たまごマフィン', note: '卵とハムをはさんだ、朝の人気もの', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40}
]}}
```

「メニュー」シートの、商品名の行を変えます。

```xml
<td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
```

`{{#if item.recommend}}` から `{{/if}}` までは、`recommend` が `true` の商品にだけ出ます。書いていない商品には、何も出ません。

★ が、メニューのパンケーキにだけ付きました。

### 遊んでみる

`recommend: true` を、別の商品に移してみてください。★ も移ります。

## 段階2: おすすめの行に色を付ける {#step2}

### 困ったこと

★ だけだと、少し地味です。行をピンク色にしたいのですが、`<tr>` に `class="bg-[--accent]"` と書くと、くり返しているので、**4つともピンク色になってしまいます。**

### 解決: おすすめのときだけ、クラスを付ける

「メニュー」シートの、商品の `<tr>` を、次のように変えます。

```xml
<tr class="{{ item.recommend ? 'font-bold bg-[--accent]' : '' }}">
```

`class` の中を、日本語にするとこうなります。

```text
{{ item.recommend ? 'font-bold bg-[--accent]' : '' }}
     おすすめ？    はい → 太字とピンク色    いいえ → 何も付けない
```

`?` の後ろが「はい」のとき、`:` の後ろが「いいえ」のときです。`''` は、何も書かないことを表します。

パンケーキの行だけが、太字とピンク色になりました。

```xml {12,14}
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
```

## 段階3: 1行おきに色を付ける {#step3}

### 困ったこと

「売上」シートは列が7つもあるので、右の「もうけ」がどの商品のものか、目で追いにくくなっています。1行おきに色を付けると読みやすくなりますが、「1行おき」は、どの商品にも書いてありません。

### 解決: くり返しの番号を使う

「売上」シートの、くり返しの始まりを、次のように変えます。

```xml
{{#each menu as item, i}}
```

`i` には、0、1、2、3 と、くり返しの番号が入ります。これを使って、クラスを付けるかどうかを決めます。

```xml
<tr class="h-24 {{ i % 2 == 1 ? 'bg-[--light]' : '' }}">
```

`%` は、割り算の余りです。`i % 2 == 1` は「2で割った余りが 1」という意味で、1 と 3 のときに「はい」になります。

薄い色の `--light` は、まだ決めていません。`<head>` の、`--main` のすぐ下に足します。

```xml
<var name="--light" value="#FBF3E4" />
```

1行おきに、薄いクリーム色になりました。

```xml {11-12}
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
```

## この章はここまで {#done}

| 困ったこと | 解決した書き方 |
|---|---|
| ある商品にだけ、文字を出したい | `{{#if}}` |
| ある商品にだけ、色を付けたい | `{{ 条件 ? 'クラス' : '' }}` |
| 1行おきに色を付けたい | `{{#each menu as item, i}}` と `i % 2 == 1` |

次は中級者編の最後です。増えてきた値を、[別のファイルに分けます](/guide/11-cafe-yaml)。

## ここまでのコード {#full}

::: details カフェ.xml の全体（10章まで）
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
    {name: 'いちごのパンケーキ', note: '焼きたてに、いちごとシロップをかけて', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50, recommend: true},
    {name: 'たまごマフィン', note: '卵とハムをはさんだ、朝の人気もの', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40}
  ]}}
  {{const staff = [
    {name: 'ひなた', wage: 1100, hours: [4, '', '', '', 4, '', '']},
    {name: 'みなと', wage: 1150, hours: ['', 6, '', '', '', 8, '']},
    {name: 'あおい', wage: 1200, hours: ['', '', '', '', '', '', 8]}
  ]}}
  <head>
    <var name="--main" value="#6F4E37" />
    <var name="--light" value="#FBF3E4" />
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
