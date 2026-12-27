---
outline: 2
---

# 4. メニューを楽に直す

**初心者編 ●●●●** ・ 中級者編 ○○○ ・ 上級者編 ○○○

メニューは、商品が増えたり、値段が変わったり、おすすめが入れ替わったりします。何度直しても困らない形にして、1章で見たメニューを完成させます。

| 写真 | 商品 | ひとこと | 値段 |
|---|---|---|---|
| <img src="../../examples/cafe/images/latte.jpg" width="180" alt="カフェラテの写真"> | カフェラテ | ミルクの泡に、葉っぱの模様を描いて | 450円 |
| <img src="../../examples/cafe/images/cocoa.jpg" width="180" alt="ホットココアの写真"> | ホットココア | ふわふわのクリームをたっぷりのせて | 480円 |
| <img src="../../examples/cafe/images/pancake.jpg" width="180" alt="いちごのパンケーキの写真"> | **★ いちごのパンケーキ** | **焼きたてに、いちごとシロップをかけて** | **620円** |
| <img src="../../examples/cafe/images/muffin.jpg" width="180" alt="たまごマフィンの写真"> | たまごマフィン | 卵とハムをはさんだ、朝の人気もの | 550円 |

## 段階1: 店名を、別のファイルに書く {#step1}

### 困ったこと

店名や値段を変えるには、`カフェ.xml` を開いて、たくさんのタグの中から、直す所を探すことになります。間違えてタグを1文字消してしまうと、ブックが作れません。

これは、よく変わる店名や値段と、ほとんど変わらない表の形が、同じファイルに混ざっているからです。

### 解決: 変わる値だけを、YAML に書く

**変わる値**と、**変わらない形**を、2つのファイルに分けます。

メモ帳で新しいファイルを作り、次の3行を貼り付けて、`練習` フォルダーに `練習.yaml` という名前で保存します。ファイルの種類と文字コードは、`カフェ.xml` のときと同じです。

```yaml
# 練習.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
```

これが YAML です。`名前: 値` を1行に1つ書くだけです。`:` の後ろには、半角スペースを1つ入れます。

- `template` は、どの XML を使うかです。
- `shop` は、自分で付けた名前です。

次に、`カフェ.xml` の店名を、`{{ shop }}` に変えます。変えるのは、この1か所だけです。

```xml {9}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

`{{ shop }}` は、「ここに、YAML の `shop` の値を入れる」という意味です。

「ブックを作る」を押します。**ここからは、`カフェ.xml` ではなく、`練習.yaml` のほうを選びます。** `練習.xlsx` ができて、さっきと同じメニューが出ます。

### 遊んでみる

`練習.yaml` の `shop` を、好きな店名に変えて作ってみてください。`カフェ.xml` には触らずに、店名が変わります。

## 段階2: 商品を4つに増やす {#step2}

### まず、知っているやり方で

いちごのパンケーキとたまごマフィンを足します。`カフェ.xml` に、`<tr>` を2行足せば、できます。

```xml
<tr><td><img src="images/pancake.jpg" height="3.3"/></td><td>いちごのパンケーキ</td><td format='#,##0"円"'>620</td></tr>
<tr><td><img src="images/muffin.jpg" height="3.3"/></td><td>たまごマフィン</td><td format='#,##0"円"'>550</td></tr>
```

### 困ったこと

写真を、少し小さくしたくなりました。`height="3.3"` は、4か所にあります。商品が20個なら、20か所です。よく見ると、4つの行で違うのは**写真と名前と値段だけ**で、あとは全部同じです。

### 解決: 1行分だけ書いて、くり返す

まず、商品を YAML に移します。

```yaml {4-16}
# 練習.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
menu:
  - name: カフェラテ
    photo: images/latte.jpg
    price: 450
  - name: ホットココア
    photo: images/cocoa.jpg
    price: 480
  - name: いちごのパンケーキ
    photo: images/pancake.jpg
    price: 620
  - name: たまごマフィン
    photo: images/muffin.jpg
    price: 550
```

`menu` の下に、商品が並びました。`-` が、1つの商品の始まりです。`name`、`photo`、`price` の書き始めは、縦にそろえます。

次に、`カフェ.xml` の商品の `<tr>` を全部消して、次の形に変えます。

```xml {12-18}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"><th>写真</th><th>商品</th><th>値段</th></tr>
      {{#each menu as item}}
      <tr>
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`{{#each menu as item}}` から `{{/each}}` までが、商品の数だけくり返されます。

| | `item` | `{{ item.name }}` | `{{ item.price }}` |
|---|---|---|---|
| 1回目 | 1つ目の商品 | カフェラテ | 450 |
| 2回目 | 2つ目の商品 | ホットココア | 480 |
| 3回目 | 3つ目の商品 | いちごのパンケーキ | 620 |
| 4回目 | 4つ目の商品 | たまごマフィン | 550 |

`item` は「今、順番が来ている商品」です。`item.name` は、「その商品の `name`」と読みます。

作ってみると、4つの商品が並びます。`height` は、1か所だけになりました。

### 遊んでみる

- `練習.yaml` に、5つ目の商品を足す。`カフェ.xml` には触りません。
- 商品の順番を入れ替える。

## 段階3: 「ひとこと」の列を足す {#step3}

新しく覚えることは、ありません。今までの書き方で、「焼きたてに、いちごとシロップをかけて」のようなひとことを足してみましょう。

自分でやってみたいときは、ここで止まって考えてみてください。ヒントは3つです。

1. YAML の商品に、`note` を足します。
2. XML の見出しに `<th>` を、商品の行に `<td>` を、1つずつ足します。
3. 列が4つになるので、店名の `colspan` と、列の幅も直します。

答えは、次のとおりです。

```yaml {6,10,14,18}
# 練習.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450
  - name: ホットココア
    note: ふわふわのクリームをたっぷりのせて
    photo: images/cocoa.jpg
    price: 480
  - name: いちごのパンケーキ
    note: 焼きたてに、いちごとシロップをかけて
    photo: images/pancake.jpg
    price: 620
  - name: たまごマフィン
    note: 卵とハムをはさんだ、朝の人気もの
    photo: images/muffin.jpg
    price: 550
```

```xml {7-8,10,12-13,19}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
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
</book>
```

## 段階4: おすすめに ★ を付ける {#step4}

### まず、知っているやり方で

`練習.yaml` で、パンケーキの名前に ★ を付けてみます。

```yaml
  - name: ★ いちごのパンケーキ
```

### 困ったこと

★ は出ました。でも、★ が商品の名前の一部になってしまいました。5章で、この YAML を使って売上表も作ります。そこにも、★ 付きの名前で出てしまいます。

### 解決: おすすめかどうかを書き、見せ方は XML で決める

パンケーキの名前を元に戻して、代わりに `recommend: true` と書きます。`true` は、「はい」という意味です。

```yaml {17}
# 練習.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450
  - name: ホットココア
    note: ふわふわのクリームをたっぷりのせて
    photo: images/cocoa.jpg
    price: 480
  - name: いちごのパンケーキ
    note: 焼きたてに、いちごとシロップをかけて
    photo: images/pancake.jpg
    price: 620
    recommend: true
  - name: たまごマフィン
    note: 卵とハムをはさんだ、朝の人気もの
    photo: images/muffin.jpg
    price: 550
```

`カフェ.xml` で変えるのは、商品名の1行だけです。

```xml
<td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
```

`{{#if item.recommend}}` から `{{/if}}` までは、`recommend` が `true` の商品にだけ出ます。書いていない商品には、何も出ません。

ここまでのコードは、次のようになります。

```xml {18}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
      {{#each menu as item}}
      <tr>
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

### 遊んでみる

`recommend: true` の行を、別の商品の下に移してみてください。★ も移ります。

## 段階5: おすすめの行に色を付ける {#step5}

### 困ったこと

★ だけだと、少し地味です。行をピンク色にしたいのですが、`<tr>` に `class="bg-[#FAD4D8]"` と書くと、くり返しているので、**4つともピンク色になってしまいます。**

### 解決: おすすめのときだけ、クラスを付ける

商品の `<tr>` を、次のように変えます。

```xml
<tr class="{{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}">
```

`class` の中を、日本語にするとこうなります。

```text
{{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}
     おすすめ？    はい → 太字とピンク色    いいえ → 何も付けない
```

`?` の後ろが「はい」のとき、`:` の後ろが「いいえ」のときです。`''` は、何も書かないことを表します。

パンケーキの行だけが、太字とピンク色になりました。ここまでのコードは、次のようになります。

```xml {16}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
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
</book>
```

## 段階6: 店の色を、YAML で変える {#step6}

### まず、知っているやり方で

抹茶色の店にしたくなったら、`カフェ.xml` の `#6F4E37` を、`#4B7F52` に書き換えます。

### 困ったこと

`#6F4E37` は、店名の帯と、見出しの2か所にあります。この先、売上やシフトのシートを足すと、もっと増えます。1か所でも忘れると、そこだけコーヒー色のままです。

### 解決: 色も YAML に書く

店名と同じように、変わる値は YAML に移します。`{{ }}` は、`class` の中でも使えます。

```yaml {4-6}
# 練習.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
theme:
  main: "#6F4E37"
  line: "#D7BFA6"
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450
  - name: ホットココア
    note: ふわふわのクリームをたっぷりのせて
    photo: images/cocoa.jpg
    price: 480
  - name: いちごのパンケーキ
    note: 焼きたてに、いちごとシロップをかけて
    photo: images/pancake.jpg
    price: 620
    recommend: true
  - name: たまごマフィン
    note: 卵とハムをはさんだ、朝の人気もの
    photo: images/muffin.jpg
    price: 550
```

```xml {10-12}
<!-- カフェ.xml -->
<book>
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
</book>
```

`theme.main` は、「`theme` の中の `main`」です。`item.name` と、同じ読み方です。

YAML の色は、`"` で囲みます。`#` から後ろは、メモとみなされるからです。

### 遊んでみる

`main` を `"#4B7F52"` に、`line` を `"#B9D1B4"` に変えてみてください。抹茶カフェになります。

## 初心者編はここまで {#done}

**1章で見たメニューが、全部自分の手で作れました！** できるようになったことを、振り返ってみます。

| 章 | できるようになったこと |
|---|---|
| 2. メニューを書く | セルと表を書く。式で計算する。「円」を付ける |
| 3. 写真と色を付ける | 写真を入れる。文字、色、線を整える |
| 4. メニューを楽に直す | 値を YAML に分ける。くり返す。条件で変える |

表を作るだけなら、もうこれで十分です。

## 中級者編の準備 {#next}

中級者編では、計算したり、色で知らせたりする「動くブック」を作ります。売れた数やバイトの時給も使うので、値がそろった YAML に替えておきます。

1. 1章で使った `ねこのひるねカフェ.yaml` を、`練習` フォルダーにコピーします（自分の店に書き換えたものでかまいません）。
2. 「ブックを作る」で、`ねこのひるねカフェ.yaml` を選びます。

同じメニューが出れば、準備は完了です。`shop` や `menu` の名前が `練習.yaml` と同じなので、`カフェ.xml` は直さなくても使えます。

それでは、[売上の計算](/guide/05-cafe-sales)へ進みましょう。
