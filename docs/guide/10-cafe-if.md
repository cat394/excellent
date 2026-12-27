---
outline: 2
---

# 10. 条件で変える

初心者編 ●●●●●●● ・ **中級者編 ●●●○** ・ 上級者編 ○○○

おすすめの商品だけに ★ と色を付けます。「この商品のときだけ」と、行によって出すものを変える書き方です。

## おすすめの商品を決める {#step1}

今週のおすすめは、いちごのパンケーキです。`menu` のパンケーキに、`recommend: true` を足します。

```xml
{{const menu = [
  {name: 'カフェラテ', note: 'ミルクの泡に、葉っぱの模様を描いて', photo: 'images/latte.jpg', price: 450, cost: 120, sold: 80},
  {name: 'ホットココア', note: 'ふわふわのクリームをたっぷりのせて', photo: 'images/cocoa.jpg', price: 480, cost: 140, sold: 45},
  {name: 'いちごのパンケーキ', note: '焼きたてに、いちごとシロップをかけて', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50}, // [!code --]
  {name: 'いちごのパンケーキ', note: '焼きたてに、いちごとシロップをかけて', photo: 'images/pancake.jpg', price: 620, cost: 220, sold: 50, recommend: true}, // [!code ++]
  {name: 'たまごマフィン', note: '卵とハムをはさんだ、朝の人気もの', photo: 'images/muffin.jpg', price: 550, cost: 200, sold: 40}
```

`true` は、「はい」を表す値です。反対の「いいえ」は、`false` と書きます。「はい」か「いいえ」のどちらかを表すこの2つを、**真偽値**といいます。`'カフェラテ'` のような文字ではないので、`'` で囲みません。

| 商品 | `recommend` | おすすめ？ |
|---|---|---|
| いちごのパンケーキ | `true` | はい |
| ほかの商品 | 書いていない | いいえ |

ほかの商品に `recommend: false` と書いても同じですが、書いていないときも「いいえ」とみなされるので、書かなくてかまいません。

まだ `recommend` を使っていないので、ブックは前と同じです。

## おすすめに ★ を付ける {#if}

「はい」のときだけ何かを出すには、`{{#if}}` を使います。

```text
{{#if 条件}}
  条件が「はい」のときに出すもの
{{/if}}
```

`{{#each}}` と同じブロックです。`{{#each}}` は中身をくり返し、`{{#if}}` は中身を出すかどうかを決めます。

「メニュー」シートの商品名の前に、「おすすめなら ★ を出す」と書きましょう。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <!-- … -->
    <tr>
      <td><img src="{{ item.photo }}" height="3.3"/></td>
      <td>{{ item.name }}</td> // [!code --]
      <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td> // [!code ++]
      <td>{{ item.note }}</td>
```

くり返しで商品が1つずつ入るたびに、`item.recommend` が調べられます。

| 商品 | `item.recommend` | できるセル |
|---|---|---|
| カフェラテ | いいえ | `<td>カフェラテ</td>` |
| いちごのパンケーキ | はい | `<td>★ いちごのパンケーキ</td>` |

ブックを作ると、パンケーキにだけ ★ が付きます。`recommend: true` を別の商品に移すと、★ も移ります。

### 比べた結果も条件になる

条件には、値を比べる式も書けます。`item.recommend` を、次のように変えてみてください。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <!-- … -->
    <tr>
      <td><img src="{{ item.photo }}" height="3.3"/></td>
      <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td> // [!code --]
      <td>{{#if item.price >= 500}}★ {{/if}}{{ item.name }}</td> // [!code ++]
      <td>{{ item.note }}</td>
```

`>=` は「以上」という意味です。`item.price >= 500` は、値段が 500円以上なら `true`、そうでなければ `false` になります。今度は、620円のパンケーキと 550円のたまごマフィンに ★ が付きました。

| 書き方 | `true` になるとき |
|---|---|
| `item.price >= 500` | 500 以上 |
| `item.price > 500` | 500 より大きい |
| `item.price == 500` | 500 と同じ |
| `item.price != 500` | 500 ではない |

試し終わったら、`item.recommend` に戻しておきます。

## おすすめとそれ以外で行を変える {#else}

★ だけだと少し地味なので、おすすめの行をピンク色の太字にします。ほかの行は、今のままにします。

「はい」のときと「いいえ」のときで、別のものを出すには、間に `{{:else}}` を入れます。

```text
{{#if 条件}}
  「はい」のときに出すもの
{{:else}}
  「いいえ」のときに出すもの
{{/if}}
```

商品の行を、「おすすめの行」と「それ以外の行」の2つに分けましょう。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <tr class="t-head"><th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th></tr>
    {{#each menu as item}}
    <tr> // [!code --]
      <td><img src="{{ item.photo }}" height="3.3"/></td> // [!code --]
      <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td> // [!code --]
      <td>{{ item.note }}</td> // [!code --]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code --]
    </tr> // [!code --]
    {{#if item.recommend}} // [!code ++]
    <tr class="font-bold bg-[--accent]"> // [!code ++]
      <td><img src="{{ item.photo }}" height="3.3"/></td> // [!code ++]
      <td>★ {{ item.name }}</td> // [!code ++]
      <td>{{ item.note }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code ++]
    </tr> // [!code ++]
    {{:else}} // [!code ++]
    <tr> // [!code ++]
      <td><img src="{{ item.photo }}" height="3.3"/></td> // [!code ++]
      <td>{{ item.name }}</td> // [!code ++]
      <td>{{ item.note }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code ++]
    </tr> // [!code ++]
    {{/if}} // [!code ++]
    {{/each}}
```

★ は「はい」の行だけに書けばよいので、商品名の前にあった `{{#if}}` はなくなりました。

ブックを作ると、パンケーキの行だけが、太字のピンク色になります。

## 短く書き直す {#ternary}

2つの行を見比べると、違うのは `<tr>` の `class` と、★ だけです。ほかの同じセルを、2回ずつ書いています。

`class` のように、**値だけを変えたいとき**は、`? :` を使うと1行で書けます。`{{ }}` の中に書く、excellent の式です。

```text
{{ 条件 ? 「はい」のときの値 : 「いいえ」のときの値 }}
```

`{{#if}}` から `{{/if}}` までを消して、1つの行に戻します。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <tr class="t-head"><th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th></tr>
    {{#each menu as item}}
    {{#if item.recommend}} // [!code --]
    <tr class="font-bold bg-[--accent]"> // [!code --]
      <td><img src="{{ item.photo }}" height="3.3"/></td> // [!code --]
      <td>★ {{ item.name }}</td> // [!code --]
      <td>{{ item.note }}</td> // [!code --]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code --]
    </tr> // [!code --]
    {{:else}} // [!code --]
    <tr> // [!code --]
      <td><img src="{{ item.photo }}" height="3.3"/></td> // [!code --]
      <td>{{ item.name }}</td> // [!code --]
      <td>{{ item.note }}</td> // [!code --]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code --]
    </tr> // [!code --]
    {{/if}} // [!code --]
    <tr class="{{ item.recommend ? 'font-bold bg-[--accent]' : '' }}"> // [!code ++]
      <td><img src="{{ item.photo }}" height="3.3"/></td> // [!code ++]
      <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td> // [!code ++]
      <td>{{ item.note }}</td> // [!code ++]
      <td format='#,##0"円"'>{{ item.price }}</td> // [!code ++]
    </tr> // [!code ++]
    {{/each}}
```

おすすめのときは `class="font-bold bg-[--accent]"` に、それ以外のときは `class=""` になります。`''` は、空の文字、つまり「何も書かない」という意味です。★ は、最初の `{{#if}}` の書き方に戻しました。

できるブックは、さっきと同じです。

| 使うもの | 向いているとき |
|---|---|
| `{{#if}}` と `{{:else}}` | タグや文字を出したり、出さなかったりする |
| `? :` | `class` などの中で、値を選ぶ |

## 1行おきに色を付ける {#stripe}

「売上」シートは列が7つもあるので、1行おきに薄い色を付けて、横に読みやすくします。

何行目かを知るには、くり返しの始まりに `, i` を足します。`i` には、0、1、2、3 と番号が入ります。

```text
{{#each menu as item, i}}
```

`%` は、割り算の余りです。`i % 2 == 1` は「2で割った余りが 1 なら」という意味なので、2行目と4行目で `true` になります。`? :` で、そのときだけ薄い色を付けます。

薄い色の `--light` も、`<head>` に足しておきます。

```xml
<head>
  <var name="--main" value="#6F4E37" />
  <var name="--light" value="#FBF3E4" /> // [!code ++]
  <var name="--line" value="#D7BFA6" />
<!-- … -->
<sheet name="売上" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <tr class="t-head">
      <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
    </tr>
    {{#each menu as item}} // [!code --]
    <tr class="h-24"> // [!code --]
    {{#each menu as item, i}} // [!code ++]
    <tr class="h-24 {{ i % 2 == 1 ? 'bg-[--light]' : '' }}"> // [!code ++]
      <td>{{ item.name }}</td>
```

次は中級者編の最後です。`{{const}}` に書いてきた値を、[別のファイルに分けます](/guide/11-cafe-yaml)。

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
