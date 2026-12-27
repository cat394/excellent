---
outline: 2
---

# 3. 写真と色を付ける

**初心者編 ●●●○** ・ 中級者編 ○○○ ・ 上級者編 ○○○

2章で作ったメニューに、写真と色を付けます。この章でも、新しく覚えることは1段階に1つだけです。

| 写真 | 商品 | 値段 |
|---|---|---|
| <img src="../../examples/cafe/images/latte.jpg" width="180" alt="カフェラテの写真"> | カフェラテ | 450円 |
| <img src="../../examples/cafe/images/cocoa.jpg" width="180" alt="ホットココアの写真"> | ホットココア | 480円 |

## 準備 {#ready}

1章で使った `cafe` フォルダーから、`images` フォルダーを `練習` フォルダーにコピーします。中に、写真が4枚入っています。

```text
練習
├─ カフェ.xml
└─ images
   ├─ latte.jpg
   ├─ cocoa.jpg
   ├─ pancake.jpg
   └─ muffin.jpg
```

## 段階1: 写真を入れる {#step1}

今のメニューは、文字だけで味気ないです。写真を入れて、見た目をよくしましょう。

### 解決: 写真も XML に書いておく

写真は `<img>` で入れます。`src` に、写真の場所を書きます。いちばん左に、写真の列を足しましょう。

```xml {6,10-12}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1">ねこのひるねカフェ　メニュー</cell>
    <table address="A3">
      <tr><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

写真を追加できました。`images/latte.jpg` は、「`カフェ.xml` と同じ所にある `images` フォルダーの中の、`latte.jpg`」という意味です。

左に1列増えたので、商品は B 列に移りました。文字が切れないように、B 列の幅も足しています。

### 遊んでみる

2つの写真の名前を入れ替えたり、`muffin.jpg` にしたりしてみてください。自分で撮った写真を `images` フォルダーに入れて、その名前を書いてもかまいません。

## 段階2: 写真の大きさをそろえる {#step2}

### 困ったこと

写真は入りましたが、**とても大きくて、商品名も値段も隠れてしまいました。** 写真が、元の大きさのまま入っているからです。

### 解決: 高さを決める

`height="3.3"` を足します。「高さを 3.3 cm にする」という意味です。

```xml {11-12}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1">ねこのひるねカフェ　メニュー</cell>
    <table address="A3">
      <tr><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

ちょうどよい大きさになり、商品名と値段が見えるようになりました。

- 幅は、写真の形に合わせて自動で決まります。
- 行の高さも、写真に合わせて自動で広がります。

### 遊んでみる

`height` を `2` や `5` に変えてみてください。大きくしすぎると、写真が A 列からはみ出して、商品名に重なります。そのときは、`<column address="A" …>` の `width` も大きくします。

## 段階3: 店名を大きくする {#step3}

ここからは、見た目です。色や文字の大きさは、`class` に書きます。まずは、店名を太字にしてみましょう。

```xml
<cell address="A1" class="font-bold">ねこのひるねカフェ　メニュー</cell>
```

太くなりました。文字の大きさも変えてみましょう。スペース区切りで、複数の `class` を書けます。

```xml
<cell address="A1" class="font-bold text-16">ねこのひるねカフェ　メニュー</cell>
```

文字が大きくなりました。`text-16` は、文字の大きさを 16 ポイントにするという意味です。

ここまでの最終的なコードは、次のようになります。

```xml {8}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="font-bold text-16">ねこのひるねカフェ　メニュー</cell>
    <table address="A3">
      <tr><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

### 遊んでみる

- `text-16` の数の部分の値を変える。
- `font-bold` を `italic`（ななめの文字）に変える。

## 段階4: 見出しに色を付ける {#step4}

色も、`class` に書きます。

| 書くもの | 意味 |
|---|---|
| `bg-[#6F4E37]` | 背景の色 |
| `text-[#FFFFFF]` | 文字の色 |

`#6F4E37` は、色を表す番号です。これはコーヒー色、`#FFFFFF` は白です。好きな色の番号は、「カラーコード」で検索すると見つかります。

### まず、知っているやり方で

見出しのセルに、1つずつ付けてみます。

```xml
<tr>
  <th class="font-bold text-[#FFFFFF] bg-[#6F4E37]">写真</th>
  <th class="font-bold text-[#FFFFFF] bg-[#6F4E37]">商品</th>
  <th class="font-bold text-[#FFFFFF] bg-[#6F4E37]">値段</th>
</tr>
```

コーヒー色の見出しになりました。

### 困ったこと

まったく同じものを、3回書いています。色を変えたくなったら、3か所とも直します。列が10個あったら、10か所です。

### 解決: 行にまとめて付ける

`<tr>` に付けると、その行のセル全部に効きます。

```xml {10}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="font-bold text-16">ねこのひるねカフェ　メニュー</cell>
    <table address="A3">
      <tr class="font-bold text-[#FFFFFF] bg-[#6F4E37]"><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

見た目は同じまま、書くのは1回だけになりました。

### 遊んでみる

`#6F4E37` を、`#4B7F52`（抹茶色）や `#B5495B`（いちご色）に変えてみてください。

## 段階5: 線を引く {#step5}

今度は、表全体に線を引きます。行にまとめて付けられたように、`<table>` に付けると、表のセル全部に効きます。

```xml {9}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="font-bold text-16">ねこのひるねカフェ　メニュー</cell>
    <table address="A3" class="border border-[#D7BFA6]">
      <tr class="font-bold text-[#FFFFFF] bg-[#6F4E37]"><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

- `border` で、格子の線が付きます。
- `border-[#D7BFA6]` で、線の色が薄い茶色になります。

`border`は黒い線で罫線を引きます。今回は薄い茶色にしたかったので、`border-[#D7BFA6]`を付けて色を上書きしました。

### 遊んでみる

`border-[#D7BFA6]` だけを消してみてください。線が黒くなります。

## 段階6: 仕上げる {#step6}

まず、店名を表と同じ幅の帯にしましょう。

列の結合には、`colspan` を使います。`colspan="3"` と書くと、A1 が A 列から C 列までの3列分に広がります。

C列の幅も足して、いい感じの幅にします。

```xml {9}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　メニュー</cell>
    <table address="A3" class="border border-[#D7BFA6]">
      <tr class="font-bold text-[#FFFFFF] bg-[#6F4E37]"><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

最後に、位置と高さを整えます。どれも、これまでと同じ `class` の仲間です。

| 書くもの | 意味 |
|---|---|
| `text-center` | 横の中央にそろえる |
| `align-middle` | 縦の中央にそろえる |
| `h-45` | 行の高さを 45 ポイントにする |

```xml {9-11}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">ねこのひるねカフェ　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]"><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

**写真入りのメニューができました！**

使えるクラスは、ほかにも[たくさんあります](/xml/class)。使いたくなったときに、見に行けば大丈夫です。

## この章はここまで {#done}

| 困ったこと | 解決した書き方 |
|---|---|
| 作り直すと、写真が消える | `<img src>` |
| 写真が大きすぎる | `height` |
| 見た目を変えたい | `class` |
| 同じ見た目を何度も書く | `<tr>` や `<table>` に付ける `class` |
| 店名を、表の幅に広げたい | `colspan` |

次は、商品を4つに増やします。そのとき困ることを、[YAML で解決します](/guide/04-cafe-menu-yaml)。
