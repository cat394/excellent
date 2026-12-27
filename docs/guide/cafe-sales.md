# 2. 売上を計算する

「売上」シートを、何もない所から作ります。1章では触らなかった `カフェ.xml` を、6つの段階で書いていきます。

| | A | B | C | D | E | F | G |
|---|---|---|---|---|---|---|---|
| **3** | **商品** | **値段** | **原価** | **売れた数** | **売上** | **材料費** | **もうけ** |
| **4** | カフェラテ | 450円 | 120円 | 80 | 36,000円 | 9,600円 | 26,400円 |
| **5** | ホットココア | 480円 | 140円 | 45 | 21,600円 | 6,300円 | 15,300円 |
| **6** | ★ いちごのタルト | 620円 | 220円 | 50 | 31,000円 | 11,000円 | 20,000円 |
| **7** | たまごサンド | 550円 | 200円 | 40 | 22,000円 | 8,000円 | 14,000円 |
| **8** | | | | **合計** | **110,600円** | **34,900円** | **75,700円** |

| 段階 | 使うもの | ブックの変化 |
|---|---|---|
| [1](#step1) | `<cell>` | 店名が出る |
| [2](#step2) | `<table>` | 商品の表が出る |
| [3](#step3) | `class` | カフェらしい色になる |
| [4](#step4) | `{{ }}`、`{{#each}}` | YAML の商品が並ぶ |
| [5](#step5) | 式 | 売上ともうけが計算される |
| [6](#step6) | `{{#if}}`、条件のクラス | おすすめが目立つ |

どの段階にも、そのときのコードを全部載せています。途中で動かなくなったら、その段階のコードを丸ごと貼り付ければ続けられます。色の付いた行が、前の段階から変わった所です。

## 段階1: 店名を書く {#step1}

XML は、`<cell>` のようなタグで内容を書くテキストファイルです。Excel のどこに、何を置くかを書きます。

1. デスクトップなどに、`練習` という名前のフォルダーを作ります。
2. メモ帳を開き、次のコードを全部貼り付けます。

   ```xml
   <!-- カフェ.xml -->
   <book>
     <sheet name="売上">
       <cell address="A1">ねこのひるねカフェ　今週の売上</cell>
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

`カフェ.xlsx` ができ、「売上」シートの A1 に店名が入ります。

- `<sheet name="売上">` は、「売上」という名前のシートです。
- `<cell address="A1">` は、A1 のセルです。`</cell>` までに書いた文字が、セルに入ります。
- `<!-- … -->` は、メモを書くためのコメントです。ブックには出ません。

## 段階2: 商品の表を作る {#step2}

`<table>` を使うと、セルを1つずつ置かずに、表をまとめて書けます。`カフェ.xml` を次のように書き換え、上書き保存して、もう一度作ります。

```xml {5-9}
<!-- カフェ.xml -->
<book>
  <sheet name="売上">
    <cell address="A1">ねこのひるねカフェ　今週の売上</cell>
    <table address="A3">
      <tr><th>商品</th><th>値段</th></tr>
      <tr><td>カフェラテ</td><td type="number" format='#,##0"円"'>450</td></tr>
      <tr><td>ホットココア</td><td type="number" format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

A3 から、見出しと商品の表が出ます。

- `<table address="A3">` は、A3 を左上にして表を置きます。
- `<tr>` が1行です。その中に、見出しなら `<th>`、ふつうのセルなら `<td>` を、左から順に書きます。
- `type="number"` は数値にします。
- `format='#,##0"円"'` は見せ方です。値は 450 のまま、「450円」と表示します。値が数値のままなので、後で計算に使えます。

`<tr>` の行をまねして、好きな商品を1つ足してみてください。

## 段階3: カフェの色にする {#step3}

見た目は `class` に書きます。スペースで区切って、いくつでも並べられます。

```xml {4-12}
<!-- カフェ.xml -->
<book>
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="12"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　今週の売上</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"><th>商品</th><th>値段</th></tr>
      <tr class="h-24"><td>カフェラテ</td><td type="number" format='#,##0"円"'>450</td></tr>
      <tr class="h-24"><td>ホットココア</td><td type="number" format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

題名がコーヒー色の帯になり、表に薄い茶色の線が付きます。

| 書いたもの | 効果 |
|---|---|
| `font-bold` | 太字 |
| `text-16` | 文字の大きさ（16ポイント） |
| `text-center` / `align-middle` | 横の中央 / 縦の中央 |
| `h-45` | 行の高さ（45ポイント） |
| `text-[#FFFFFF]` / `bg-[#6F4E37]` | 文字の色 / 背景の色 |
| `border border-[#D7BFA6]` | 格子の線と、その色 |

`colspan="2"` は、右のセルまで広げて2列分を1つにします。`<column>` は列の幅です。使えるクラスは、ほかにも[たくさんあります](/xml/class)。

## 段階4: 商品をYAMLから入れる {#step4}

商品が増えるたびに `<tr>` を書くのは大変です。1章で使った YAML から、値を入れるようにします。

1章の `ねこのひるねカフェ.yaml` を、`練習` フォルダーにコピーします。自分の店に書き換えたものでかまいません（[元の内容](/guide/first-book#edit)）。`カフェ.xml` は、次のように変えます。

```xml {8-16}
<!-- カフェ.xml -->
<book>
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="12"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]"><th>商品</th><th>値段</th></tr>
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

ここからは、`カフェ.xml` ではなく、**YAML のほう**（`ねこのひるねカフェ.yaml`）を選んで作ります。YAML に書いた商品が、全部並びます。

- `{{ shop }}` の所に、YAML の `shop` の値が入ります。`{{ theme.main }}` は、`theme` の中の `main` の値です。このように、`class` の中でも使えます。
- `{{#each menu as item}}` から `{{/each}}` までを、`menu` に書いた商品の数だけくり返します。1つ分の商品を `item` と呼んで、`{{ item.name }}` で名前を入れます。
- どの XML を使うかは、YAML の `template: カフェ.xml` で決まります。

## 段階5: 売上ともうけを計算する {#step5}

原価と売れた数の列を足し、売上、材料費、もうけを Excel の式で計算します。

```xml {6,8,10-11,17-21,24-28}
<!-- カフェ.xml -->
<book>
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
      {{#each menu as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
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
</book>
```

できたブックで「売れた数」を書き換えると、売上ともうけも変わります。

`type="formula-r1c1"` は、Excel の式を入れます。くり返す行では「B4」のような番地を決められないので、**自分のセルから見た場所**で書きます。

| 式 | 意味 | 計算していること |
|---|---|---|
| `=RC[-3]*RC[-1]` | 3つ左 × 1つ左 | 売上 ＝ 値段 × 売れた数 |
| `=RC[-3]*RC[-2]` | 3つ左 × 2つ左 | 材料費 ＝ 原価 × 売れた数 |
| `=RC[-2]-RC[-1]` | 2つ左 − 1つ左 | もうけ ＝ 売上 − 材料費 |
| `=SUM(R[-4]C:R[-1]C)` | 4つ上から1つ上までの合計 | 商品が4つのときの合計 |

合計の式の 4 は、商品の数で変わります。そこで、`{{ menu.length }}`（商品の件数）と書いて、YAML に合わせて変わるようにしています。

## 段階6: おすすめを目立たせる {#step6}

変わるのは3行だけです。

```xml {13-15}
<!-- カフェ.xml -->
<book>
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
</book>
```

おすすめの行に ★ とピンク色が付き、1行おきに薄いクリーム色になります。

- `{{#if item.recommend}}★ {{/if}}` は、YAML に `recommend: true` がある商品だけに ★ を付けます。
- `{{ item.recommend ? '…' : '' }}` は、おすすめなら `?` の後ろのクラスを付け、そうでなければ何も付けません。
- `, i` は 0 から始まる番号です。`i % 2 == 1` は「2で割った余りが1」で、1行おきに成り立ちます。

薄いクリーム色とピンク色は、まだ XML に直接書いています。[6章](/guide/cafe-theme)で、YAML の `theme` から変えられるようにします。

**売上シートのできあがりです。** これだけでも、売上表として使えます。次は、店で働くバイトの[シフトを組みます](/guide/cafe-shift)。
