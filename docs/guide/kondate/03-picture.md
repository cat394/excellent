---
outline: 2
---

# 3. 絵と色を付ける

2章で作った表に、絵と色を付けます。

| 絵 | 料理 | 時間 |
|---|---|---|
| <img src="../../../examples/kondate/images/gohan.png" width="130" alt="ごはんの絵"> | ごはん | 60&#8288;分 |
| <img src="../../../examples/kondate/images/misoshiru.png" width="130" alt="豆腐の味噌汁の絵"> | 豆腐の味噌汁 | 15&#8288;分 |

## 準備 {#ready}

1章で使った `kondate` フォルダーから、`images` フォルダーを `練習` フォルダーにコピーします。中に、絵が5枚入っています。

```text
練習
├─ 献立.xml
└─ images
   ├─ gohan.png
   ├─ misoshiru.png
   ├─ yakizake.png
   ├─ nanohana.png
   └─ dashimaki.png
```

## 絵を入れる {#step1}

どんな料理かが、ひと目で分かるようにしましょう。

絵や写真は `<img>` で入れます。`src` に、絵のファイルの場所を書きます。いちばん左に、絵の列を足しましょう。

```xml
<!-- 献立.xml -->
<book>
  <sheet name="料理">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/> // [!code ++]
    </head>
    <cell address="A1">春の献立</cell>
    <table address="A3">
      <tr><th>料理</th><th>時間</th></tr> // [!code --]
      <tr><td>ごはん</td><td format='0"分"'>60</td></tr> // [!code --]
      <tr><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr> // [!code --]
      <tr><th>絵</th><th>料理</th><th>時間</th></tr> // [!code ++]
      <tr><td><img src="images/gohan.png"/></td><td>ごはん</td><td format='0"分"'>60</td></tr> // [!code ++]
      <tr><td><img src="images/misoshiru.png"/></td><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr> // [!code ++]
    </table>
  </sheet>
</book>
```

絵が入りました。`images/gohan.png` は、「`献立.xml` と同じ所にある `images` フォルダーの中の、`gohan.png`」という意味です。

左に1列増えたので、料理は B 列に移りました。文字が切れないように、B 列の幅も足しています。

### 遊んでみる

2つの絵の名前を入れ替えたり、`dashimaki.png` にしたりしてみてください。自分で撮った料理の写真を `images` フォルダーに入れて、その名前を書いてもかまいません。

## 絵の大きさを決める {#step2}

絵は、元の大きさのまま入ります。今は大きすぎて、料理の名前と時間が隠れているので、`height="3.3"` を足します。「高さを 3.3 cm にする」という意味です。

```xml
<!-- 献立.xml -->
<book>
  <sheet name="料理">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1">春の献立</cell>
    <table address="A3">
      <tr><th>絵</th><th>料理</th><th>時間</th></tr>
      <tr><td><img src="images/gohan.png"/></td><td>ごはん</td><td format='0"分"'>60</td></tr> // [!code --]
      <tr><td><img src="images/misoshiru.png"/></td><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr> // [!code --]
      <tr><td><img src="images/gohan.png" height="3.3"/></td><td>ごはん</td><td format='0"分"'>60</td></tr> // [!code ++]
      <tr><td><img src="images/misoshiru.png" height="3.3"/></td><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr> // [!code ++]
    </table>
  </sheet>
</book>
```

ちょうどよい大きさになり、料理の名前と時間が見えるようになりました。

- 幅は、絵の形に合わせて自動で決まります。
- 行の高さも、絵に合わせて自動で広がります。

### 遊んでみる

`height` を `2` や `5` に変えてみてください。大きくしすぎると、絵が A 列からはみ出して、料理の名前に重なります。そのときは、`<column address="A" …>` の `width` も大きくします。

## 題名を大きくする {#step3}

ここからは、見た目です。色や文字の大きさは、`class` に書きます。まずは、題名を大きくしてみましょう。

```xml
<cell address="A1">春の献立</cell> // [!code --]
<cell address="A1" class="text-16">春の献立</cell> // [!code ++]
```

文字が大きくなりました。`text-16` は、文字の大きさを 16 ポイントにするという意味です。

ここまでの最終的なコードは、次のようになります。

```xml
<!-- 献立.xml -->
<book>
  <sheet name="料理">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="text-16">春の献立</cell>
    <table address="A3">
      <tr><th>絵</th><th>料理</th><th>時間</th></tr>
      <tr><td><img src="images/gohan.png" height="3.3"/></td><td>ごはん</td><td format='0"分"'>60</td></tr>
      <tr><td><img src="images/misoshiru.png" height="3.3"/></td><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr>
    </table>
  </sheet>
</book>
```

### 遊んでみる

- `text-16` の数の部分の値を変える。
- `text-16` を `text-16 font-bold` に変える。題名が太字になります。`class` には、スペースで区切って、いくつでも書けます。

## 見出しに色を付ける {#step4}

色も、`class` に書きます。

| 書くもの | 意味 |
|---|---|
| `text-[#316745]` | 文字の色 |
| `bg-[#E2EEDA]` | 背景の色 |

`#316745` は、色を表す番号です。これは千歳緑（ちとせみどり）という深い緑、`#E2EEDA` は、白緑（びゃくろく）に近い淡い緑です。好きな色の番号は、「カラーコード」で検索すると見つかります。

見出しの行に付けましょう。`<tr>` に `class` を書くと、その行のセル全部に効きます。

```xml
<!-- 献立.xml -->
<book>
  <sheet name="料理">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="text-16">春の献立</cell>
    <table address="A3">
      <tr><th>絵</th><th>料理</th><th>時間</th></tr> // [!code --]
      <tr class="text-[#316745] bg-[#E2EEDA]"><th>絵</th><th>料理</th><th>時間</th></tr> // [!code ++]
      <tr><td><img src="images/gohan.png" height="3.3"/></td><td>ごはん</td><td format='0"分"'>60</td></tr>
      <tr><td><img src="images/misoshiru.png" height="3.3"/></td><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr>
    </table>
  </sheet>
</book>
```

淡い緑の見出しになりました。

### 遊んでみる

背景の `#E2EEDA` を、`#F1E2E0`（桜のような淡い色）や `#EDEDEB`（淡い灰色）に変えてみてください。

## 線を引く {#step5}

今度は、表全体に線を引きます。行にまとめて付けられたように、`<table>` に付けると、表のセル全部に効きます。

```xml
<!-- 献立.xml -->
<book>
  <sheet name="料理">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="text-16">春の献立</cell>
    <table address="A3"> // [!code --]
    <table address="A3" class="border border-[#CFCCC2]"> // [!code ++]
      <tr class="text-[#316745] bg-[#E2EEDA]"><th>絵</th><th>料理</th><th>時間</th></tr>
      <tr><td><img src="images/gohan.png" height="3.3"/></td><td>ごはん</td><td format='0"分"'>60</td></tr>
      <tr><td><img src="images/misoshiru.png" height="3.3"/></td><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr>
    </table>
  </sheet>
</book>
```

- `border` で、格子の線が付きます。
- `border-[#CFCCC2]` で、線の色が薄い灰色になります。

`border`は黒い線で罫線を引きます。今回は薄い灰色にしたかったので、`border-[#CFCCC2]`を付けて色を上書きしました。

### 遊んでみる

`border-[#CFCCC2]` だけを消してみてください。線が黒くなります。

## 仕上げる {#step6}

まず、題名のセルを、表と同じ幅に広げます。

列の結合には、`colspan` を使います。`colspan="3"` と書くと、A1 が A 列から C 列までの3列分に広がります。

C列の幅も足します。

```xml
<!-- 献立.xml -->
<book>
  <sheet name="料理">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/> // [!code ++]
    </head>
    <cell address="A1" class="text-16">春の献立</cell> // [!code --]
    <cell address="A1" colspan="3" class="text-16">春の献立</cell> // [!code ++]
    <table address="A3" class="border border-[#CFCCC2]">
      <tr class="text-[#316745] bg-[#E2EEDA]"><th>絵</th><th>料理</th><th>時間</th></tr>
      <tr><td><img src="images/gohan.png" height="3.3"/></td><td>ごはん</td><td format='0"分"'>60</td></tr>
      <tr><td><img src="images/misoshiru.png" height="3.3"/></td><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr>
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

```xml
<!-- 献立.xml -->
<book>
  <sheet name="料理">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16">春の献立</cell> // [!code --]
    <table address="A3" class="border border-[#CFCCC2]"> // [!code --]
      <tr class="text-[#316745] bg-[#E2EEDA]"><th>絵</th><th>料理</th><th>時間</th></tr> // [!code --]
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">春の献立</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code ++]
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"><th>絵</th><th>料理</th><th>時間</th></tr> // [!code ++]
      <tr><td><img src="images/gohan.png" height="3.3"/></td><td>ごはん</td><td format='0"分"'>60</td></tr>
      <tr><td><img src="images/misoshiru.png" height="3.3"/></td><td>豆腐の味噌汁</td><td format='0"分"'>15</td></tr>
    </table>
  </sheet>
</book>
```

**絵の入った、料理の表ができました。**

使えるクラスは、ほかにも[たくさんあります](/xml/class)。使いたくなったときに、見に行けば大丈夫です。

次は、材料の買い物にいくらかかるかを計算します。
