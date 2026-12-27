# はじめてのブック

おうちカフェのメニュー表を作ります。数を選ぶと合計が変わるので、できたブックで注文も取れます。

| | A | B | C | D |
|---|---|---|---|---|
| **1** | **ねこのひるねカフェ** | | | |
| **2** | *本日のおすすめは、いちごのタルトです* | | | |
| **3** | | | | |
| **4** | **メニュー** | **値段** | **数** | **小計** |
| **5** | カフェラテ | 450円 | 2 | 900円 |
| **6** | ホットココア | 480円 | 0 | 0円 |
| **7** | **★ いちごのタルト** | **620円** | **1** | **620円** |
| **8** | たまごサンド | 550円 | 0 | 0円 |
| **9** | | | **合計** | **1,520円** |

題名はコーヒー色、おすすめの行はピンクになります。

- **[第1部](#part1)**：完成品の値を書き換えて、自分のカフェのメニュー表にします。
- **[第2部](#part2)**：同じメニュー表を、何もない所から自分で作ります。

先に[使い方](/guide/getting-started)の手順1〜4をすませて、`excellent.xlsm` を使えるようにしておきます。

## 第1部: 自分のカフェを開く {#part1}

### 完成品を作ってみる

1. ダウンロードした ZIP の `examples` フォルダーから、`cafe` フォルダーをデスクトップなどにコピーします。中には、次の2つのファイルがあります。

   | ファイル | 書いてあること |
   |---|---|
   | `ねこのひるねカフェ.yaml` | 店名やメニューなど、変えたい値 |
   | `カフェ.xml` | 表の形、色、計算など、ブックの作り方 |

2. `excellent.xlsm` の「ブックを作る」を押し、`ねこのひるねカフェ.yaml` を選びます。

同じフォルダーに `ねこのひるねカフェ.xlsx` ができて、開きます。「数」の列のセルを選ぶと ▼ が出るので、好きな数を選んでみてください。小計と合計が変わります。

うまくいかないときは、[困ったとき](/guide/troubleshooting)を見てください。

### 自分の店に変える

`ねこのひるねカフェ.yaml` を右クリックして、「プログラムから開く」でメモ帳を選びます。中身は、`名前: 値` を並べた YAML という形です。

```yaml
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
message: 本日のおすすめは、いちごのタルトです
color: "#6F4E37"
menu:
  - name: カフェラテ
    price: 450
  - name: ホットココア
    price: 480
  - name: いちごのタルト
    price: 620
    recommend: true
  - name: たまごサンド
    price: 550
```

次のように書き換えて、上書き保存します。

| 変えたいこと | 書き換える所 |
|---|---|
| 店名、ひとこと | `shop`、`message` の `:` の後ろ |
| 店の色 | `color`。緑なら `"#4B7F52"`、青なら `"#3B6EA5"` です。`"` は残します |
| メニュー | `name` と `price`。`price` は、数字だけを書きます |
| おすすめ | `recommend: true` の行を、おすすめにしたいメニューの下に移します |

メニューを増やすときは、いちばん下に2行を足します。行の始めのスペースの数を、上のメニューとそろえてください。

```yaml
  - name: レモンスカッシュ
    price: 520
```

できたブックを開いていれば閉じます。もう一度「ブックを作る」で同じ YAML を選び、「上書きしますか？」に「はい」と答えると、自分のカフェのメニュー表になります。

`:` の後ろには、半角スペースが1つ要ります。タブは使えません。

## 第2部: 自分で作る {#part2}

第1部では触らなかった `カフェ.xml` を、少しずつ書いていきます。6つの段階で、第1部と同じものができあがります。

| 段階 | 使うもの | ブックの変化 |
|---|---|---|
| [1](#step1) | `<cell>` | 店名が出る |
| [2](#step2) | `<table>` | メニューの表が出る |
| [3](#step3) | `class` | カフェらしい色になる |
| [4](#step4) | `{{ }}`、`{{#each}}` | YAML のメニューが並ぶ |
| [5](#step5) | 式 | 数を変えると、合計が変わる |
| [6](#step6) | `{{#if}}`、入力規則 | おすすめが目立ち、数を ▼ で選べる |

どの段階にも、そのときのコードを全部載せています。途中で動かなくなったら、その段階のコードを丸ごと貼り付ければ続けられます。色の付いた行が、前の段階から変わった所です。

### 段階1: 店名を書く {#step1}

XML は、`<cell>` のようなタグで内容を書くテキストファイルです。Excel のどこに、何を置くかを書きます。

1. デスクトップなどに、`練習` という名前のフォルダーを作ります。
2. メモ帳を開き、次のコードを全部貼り付けます。

   ```xml
   <!-- カフェ.xml -->
   <book>
     <sheet name="メニュー">
       <cell address="A1">ねこのひるねカフェ</cell>
       <cell address="A2">本日のおすすめは、いちごのタルトです</cell>
     </sheet>
   </book>
   ```

3. 「名前を付けて保存」で、次のように選び、`練習` フォルダーに保存します。

   | 欄 | 選ぶもの |
   |---|---|
   | ファイル名 | `カフェ.xml` |
   | ファイルの種類 | すべてのファイル |
   | 文字コード（エンコード） | UTF-8 |

4. 「ブックを作る」を押し、`カフェ.xml` を選びます。

`カフェ.xlsx` ができ、「メニュー」シートの A1 に店名、A2 にひとことが入ります。

- `<sheet name="メニュー">` は、「メニュー」という名前のシートです。
- `<cell address="A1">` は、A1 のセルです。`</cell>` までに書いた文字が、セルに入ります。
- `<!-- … -->` は、メモを書くためのコメントです。ブックには出ません。

### 段階2: メニューの表を作る {#step2}

`<table>` を使うと、セルを1つずつ置かずに、表をまとめて書けます。`カフェ.xml` を次のように書き換え、上書き保存して、もう一度作ります。

```xml {6-10}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <cell address="A1">ねこのひるねカフェ</cell>
    <cell address="A2">本日のおすすめは、いちごのタルトです</cell>
    <table address="A4">
      <tr><th>メニュー</th><th>値段</th></tr>
      <tr><td>カフェラテ</td><td type="number" format='#,##0"円"'>450</td></tr>
      <tr><td>ホットココア</td><td type="number" format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

A4 から、見出しとメニューの表が出ます。

- `<table address="A4">` は、A4 を左上にして表を置きます。
- `<tr>` が1行です。その中に、見出しなら `<th>`、ふつうのセルなら `<td>` を、左から順に書きます。
- `type="number"` は数値にします。数値にしておくと、後で計算に使えます。
- `format='#,##0"円"'` は見せ方です。値は 450 のまま、「450円」と表示します。

`<tr>` の行をまねして、好きなメニューを1つ足してみてください。

### 段階3: カフェの色にする {#step3}

見た目は `class` に書きます。スペースで区切って、いくつでも並べられます。

```xml {4-13}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="26"/>
      <column address="B" width="12"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-20 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ</cell>
    <cell address="A2" colspan="2" class="italic text-center align-middle h-24 text-[#6F4E37]">本日のおすすめは、いちごのタルトです</cell>
    <table address="A4" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"><th>メニュー</th><th>値段</th></tr>
      <tr class="h-24"><td>カフェラテ</td><td type="number" format='#,##0"円"'>450</td></tr>
      <tr class="h-24"><td>ホットココア</td><td type="number" format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

題名がコーヒー色の帯になり、表に薄い茶色の線が付きます。

| 書いたもの | 効果 |
|---|---|
| `font-bold` / `italic` | 太字 / 斜体 |
| `text-20` | 文字の大きさ（20ポイント） |
| `text-center` / `align-middle` | 横の中央 / 縦の中央 |
| `h-45` | 行の高さ（45ポイント） |
| `text-[#FFFFFF]` / `bg-[#6F4E37]` | 文字の色 / 背景の色 |
| `border border-[#D7BFA6]` | 格子の線と、その色 |

`colspan="2"` は、右のセルまで広げて2列分を1つにします。`<column>` は列の幅です。使えるクラスは、ほかにも[たくさんあります](/xml/class)。

### 段階4: メニューをYAMLから入れる {#step4}

メニューが増えるたびに `<tr>` を書くのは大変です。第1部で使った YAML から、値を入れるようにします。

`練習` フォルダーに、`ねこのひるねカフェ.yaml` を置きます。第1部で書き換えた自分のファイルをコピーしても、次のコードを貼り付けて作ってもかまいません。

```yaml
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
message: 本日のおすすめは、いちごのタルトです
color: "#6F4E37"
menu:
  - name: カフェラテ
    price: 450
  - name: ホットココア
    price: 480
  - name: いちごのタルト
    price: 620
    recommend: true
  - name: たまごサンド
    price: 550
```

`カフェ.xml` は、次のように変えます。

```xml {8-9,11-17}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="26"/>
      <column address="B" width="12"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-20 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ color }}]">{{ shop }}</cell>
    <cell address="A2" colspan="2" class="italic text-center align-middle h-24 text-[{{ color }}]">{{ message }}</cell>
    <table address="A4" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ color }}]"><th>メニュー</th><th>値段</th></tr>
      {{#each menu as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

ここからは、`カフェ.xml` ではなく、**YAML のほう**（`ねこのひるねカフェ.yaml`）を選んで作ります。YAML に書いたメニューが、全部並びます。

- `{{ shop }}` の所に、YAML の `shop` の値が入ります。`{{ color }}` のように、`class` の中でも使えます。
- `{{#each menu as item}}` から `{{/each}}` までを、`menu` に書いたメニューの数だけくり返します。1つ分のメニューを `item` と呼んで、`{{ item.name }}` で名前を入れます。
- どの XML を使うかは、YAML の `template: カフェ.xml` で決まります。

### 段階5: 合計を計算する {#step5}

「数」と「小計」の列、「合計」の行を足します。

```xml {7-8,10-11,13,18-19,22-24}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="26"/>
      <column address="B" width="12"/>
      <column address="C" width="8"/>
      <column address="D" width="14"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-20 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ color }}]">{{ shop }}</cell>
    <cell address="A2" colspan="4" class="italic text-center align-middle h-24 text-[{{ color }}]">{{ message }}</cell>
    <table address="A4" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ color }}]"><th>メニュー</th><th>値段</th><th>数</th><th>小計</th></tr>
      {{#each menu as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
        <td type="number" class="text-center">0</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[#EAD7BF]">
        <td colspan="3" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```

「数」に 2 と入れると、小計と合計が変わります。

- `type="formula-r1c1"` は、Excel の式を入れます。くり返す行では「B5」のような番地を決められないので、自分のセルから見た場所で書きます。
- `=RC[-2]*RC[-1]` は「2つ左 × 1つ左」、つまり「値段 × 数」です。
- `=SUM(R[-4]C:R[-1]C)` なら「4つ上から1つ上までの合計」です。メニューの数は変わるので、4 の所を `{{ menu.length }}`（メニューの件数）にしています。

### 段階6: おすすめを目立たせる {#step6}

最後の仕上げです。

```xml {3-12,24-26,28}
<!-- カフェ.xml -->
<book>
  <head>
    <rule name="count" type="list">
      <option>0</option>
      <option>1</option>
      <option>2</option>
      <option>3</option>
      <option>4</option>
      <option>5</option>
    </rule>
  </head>
  <sheet name="メニュー">
    <head>
      <column address="A" width="26"/>
      <column address="B" width="12"/>
      <column address="C" width="8"/>
      <column address="D" width="14"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-20 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ color }}]">{{ shop }}</cell>
    <cell address="A2" colspan="4" class="italic text-center align-middle h-24 text-[{{ color }}]">{{ message }}</cell>
    <table address="A4" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ color }}]"><th>メニュー</th><th>値段</th><th>数</th><th>小計</th></tr>
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[#FBF3E4]' : '' }} {{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}">
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
        <td type="number" class="text-center" rule="count">0</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[#EAD7BF]">
        <td colspan="3" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```

おすすめの行に ★ とピンク色が付き、1行おきに薄いクリーム色になります。「数」は ▼ から選べます。**これで、第1部の完成品と同じメニュー表のできあがりです。**

- `{{#if item.recommend}}★ {{/if}}` は、`recommend` があるメニューだけに ★ を付けます。
- `{{ item.recommend ? '…' : '' }}` は、おすすめなら `?` の後ろのクラスを付け、そうでなければ何も付けません。
- `, i` は 0 から始まる番号です。`i % 2 == 1` は「2で割った余りが1」で、1行おきに成り立ちます。
- `<rule>` は Excel の「データの入力規則」です。`rule="count"` と書いたセルで、`<option>` から選べます。

## もっと遊ぶ {#play}

作ったメニュー表を、自分で変えてみましょう。

| やってみること | ヒント |
|---|---|
| 「限定」の印を付ける | YAML に `limited: true` を足し、★ と同じように `{{#if item.limited}}【限定】{{/if}}` と書く |
| 数を10まで選べるようにする | `<option>` を足す |
| メニューの写真を入れる | [画像を置く](/xml/cells#img) |
| 友だちの店のメニュー表も作る | YAML をコピーして、別の名前で保存して書き換える。`カフェ.xml` は同じものを使える |
| A4の紙に印刷する | [印刷の設定](/xml/print) |

仕事で使う帳票も、作り方は同じです。見積書やガントチャートの完成品が、[すぐに試せる例](/guide/getting-started#examples)にあります。繰り返しや条件の詳しい書き方は、[テンプレートとYAML](/template/)にあります。
