---
outline: 2
---

# 2. 写真入りのメニューを作る

**初心者編 ●●○** ・ 中級者編 ○○○ ・ 上級者編 ○○○

何もない所から、写真の付いたメニューを作ります。この章では、商品を2つだけ入れます。

| 写真 | 商品 | 値段 |
|---|---|---|
| <img src="../../examples/cafe/images/latte.jpg" width="180" alt="カフェラテの写真"> | カフェラテ | 450円 |
| <img src="../../examples/cafe/images/cocoa.jpg" width="180" alt="ホットココアの写真"> | ホットココア | 480円 |

どの段階にも、そのときのコードを全部載せています。色の付いた行が、前から変わった所です。途中で動かなくなったら、コードを丸ごと貼り付ければ続けられます。

## 準備 {#ready}

1. デスクトップなどに、`練習` という名前のフォルダーを作ります。
2. 1章で使った `cafe` フォルダーから、`images` フォルダーを `練習` にコピーします。

## 段階1: 店名を書く {#step1}

ブックの作り方は、XML というテキストファイルに書きます。

1. メモ帳を開き、次のコードを全部貼り付けます。

   ```xml
   <!-- カフェ.xml -->
   <book>
     <sheet name="メニュー">
       <cell address="A1">ねこのひるねカフェ　メニュー</cell>
     </sheet>
   </book>
   ```

2. 「名前を付けて保存」で、次のように選び、`練習` フォルダーに保存します。

   | 欄 | 選ぶもの |
   |---|---|
   | ファイル名 | `カフェ.xml` |
   | ファイルの種類 | すべてのファイル |
   | 文字コード（エンコード） | UTF-8 |

3. 「ブックを作る」を押し、`カフェ.xml` を選びます。

`カフェ.xlsx` ができ、「メニュー」シートの A1 に店名が入ります。**`<cell address="A1">` は「A1 のセルに、これを入れる」という意味です。**

`<!-- … -->` はメモです。ブックには出ません。

## 段階2: 商品を並べる {#step2}

### まず、知っているやり方で

`<cell>` を使えば、商品も書けそうです。`カフェ.xml` を次のように書き換え、上書き保存して、もう一度作ります。

```xml {5-10}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <cell address="A1">ねこのひるねカフェ　メニュー</cell>
    <cell address="B3">商品</cell>
    <cell address="C3">値段</cell>
    <cell address="B4">カフェラテ</cell>
    <cell address="C4" type="number" format='#,##0"円"'>450</cell>
    <cell address="B5">ホットココア</cell>
    <cell address="C5" type="number" format='#,##0"円"'>480</cell>
  </sheet>
</book>
```

ちゃんと並びました。`type="number"` は数値、`format='#,##0"円"'` は「450円」という見せ方です。

### 困ったこと

カフェラテの上に、「本日のコーヒー」を足したくなったとします。B4 と C4 は、もうカフェラテが使っています。`B4` を `B5` に、`C4` を `C5` に、`B5` を `B6` に…と、**下にある番地を全部書き直すことになります。** 商品が10個あったら、20か所です。

### 解決: 表は `<table>` で書く

番地を書くのは、表の左上だけにします。

```xml {5-9}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <cell address="A1">ねこのひるねカフェ　メニュー</cell>
    <table address="A3">
      <tr><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td></td><td>カフェラテ</td><td type="number" format='#,##0"円"'>450</td></tr>
      <tr><td></td><td>ホットココア</td><td type="number" format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

- `<tr>` が1行です。中に、見出しなら `<th>`、ふつうのセルなら `<td>` を、左から順に書きます。
- 間に `<tr>` を1行足すだけで、その下は自動でずれます。商品を足して、試してみてください。

いちばん左は、写真を入れる列です。次の段階まで空けておきます。

## 段階3: 写真を入れる {#step3}

### まず、知っているやり方で

できた `カフェ.xlsx` に、Excel の「挿入 → 画像」で `images` フォルダーの `latte.jpg` を入れてみてください。大きな写真が出るので、縮めて、カフェラテの行に合わせます。

### 困ったこと

`カフェ.xml` で、カフェラテの値段を 460 に変えて、作り直してみてください。**さっき合わせた写真が消えています。** ブックは毎回新しく作られるので、Excel で手を入れた所は残りません。商品の数だけ、写真を合わせる作業がやり直しになります。

### 解決: 写真も `<img>` で書いておく

```xml {4-6,10-11}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1">ねこのひるねカフェ　メニュー</cell>
    <table address="A3">
      <tr><th>写真</th><th>商品</th><th>値段</th></tr>
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td type="number" format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td type="number" format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

- `src` は写真の場所です。`カフェ.xml` のあるフォルダーから見た書き方をします。
- `height="3.3"` は、写真の高さ（cm）です。幅は、写真の形に合わせて決まります。行の高さも、写真に合わせて広がります。
- 列の幅は、写真に合わせて広がりません。そこで、`<column>` で A 列を広げています。

何度作り直しても、写真は同じ大きさ、同じ場所に入ります。

## 段階4: カフェの色にする {#step4}

### まず、知っているやり方で

色や文字の大きさは、`class` に書きます。見出しをコーヒー色にするなら、セルに1つずつ付ける方法があります。

```xml
<tr>
  <th class="font-bold text-[#FFFFFF] bg-[#6F4E37]">写真</th>
  <th class="font-bold text-[#FFFFFF] bg-[#6F4E37]">商品</th>
  <th class="font-bold text-[#FFFFFF] bg-[#6F4E37]">値段</th>
</tr>
```

### 困ったこと

同じことを、列の数だけ書いています。色を変えるときも、全部を直すことになります。

### 解決: 外側のタグにまとめて付ける

`<tr>` に付けると1行全部に、`<table>` に付けると表全部に効きます。題名も帯にしましょう。

```xml {6-7,9-11}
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
      <tr><td><img src="images/latte.jpg" height="3.3"/></td><td>カフェラテ</td><td type="number" format='#,##0"円"'>450</td></tr>
      <tr><td><img src="images/cocoa.jpg" height="3.3"/></td><td>ホットココア</td><td type="number" format='#,##0"円"'>480</td></tr>
    </table>
  </sheet>
</book>
```

| 書いたもの | 効果 |
|---|---|
| `font-bold` / `text-16` | 太字 / 文字の大きさ（16ポイント） |
| `text-center` / `align-middle` | 横の中央 / 縦の中央 |
| `h-45` | 行の高さ（45ポイント） |
| `text-[#FFFFFF]` / `bg-[#6F4E37]` | 文字の色 / 背景の色 |
| `border border-[#D7BFA6]` | 格子の線と、その色 |
| `colspan="3"` | 右のセルまで広げて、3列分を1つにする |

使えるクラスは、ほかにも[たくさんあります](/xml/class)。

**写真入りのメニューができました。** 次は、残りの商品も足して、[直すのを楽にします](/guide/cafe-menu-yaml)。
