# クラス

見た目は、`class` に書きます。`font-bold`（太字）のような言葉を、スペースで区切って並べます。

```xml
<!-- 見た目.xml -->
<book>
  <sheet name="見た目" class="tab-[#316745]">
    <cell address="A1" class="font-bold text-16 text-[#316745]">売上のまとめ</cell>
    <table address="A3" class="border border-outer border-medium">
      <tr class="font-bold text-center bg-[#E2EEDA] h-24">
        <th class="w-20">品名</th>
        <th class="w-12">金額</th>
      </tr>
      <tr>
        <td>部品A</td>
        <td type="number" format="#,##0">1200</td>
      </tr>
      <tr class="text-[#C00000]">
        <td>部品B</td>
        <td type="number" format="#,##0">-800</td>
      </tr>
    </table>
  </sheet>
</book>
```

見出しの行は緑の背景の太字、部品Bの行は赤い文字になります。

`class` は、表にも、行にも、セルにも書けます。「表 → 行 → セル」の順に付き、ぶつかったときは内側を使います。

## 文字 {#text}

| クラス | 効果 |
|---|---|
| `font-bold` | 太字 |
| `italic` | 斜体 |
| `underline` | 下線 |
| `line-through` | 取り消し線 |
| `text-11` | 文字の大きさ（ポイント）。`text-10.5` のように小数も書けます |
| `text-[#1F4E79]` | 文字の色 |
| `font-[メイリオ]` | フォント。名前の中のスペースは `_` で書きます（`font-[Yu_Gothic_UI]`） |

表や行に付けたものを、1つのセルだけでやめるときは、次のクラスを使います。

| クラス | 効果 |
|---|---|
| `font-normal` | 太字にしない |
| `not-italic` | 斜体にしない |
| `no-underline` | 下線にしない |

## 位置と折り返し {#align}

| クラス | 効果 |
|---|---|
| `text-left` / `text-center` / `text-right` | 横の位置（左・中央・右） |
| `align-top` / `align-middle` / `align-bottom` | 縦の位置（上・中央・下） |
| `wrap` | 折り返して、全体を表示する |
| `shrink` | 縮小して、全体を表示する |

## 背景 {#background}

| クラス | 効果 |
|---|---|
| `bg-[#E2EEDA]` | 背景の色 |

## 線 {#border}

どこに引くかを書きます。

| クラス | 効果 |
|---|---|
| `border` | 格子 |
| `border-outer` | 外枠だけ |
| `border-t` / `border-b` / `border-l` / `border-r` | 上・下・左・右だけ |

その後ろに、どんな線かを書きます。

| クラス | 効果 |
|---|---|
| `border-medium` / `border-thick` | 中くらいの線 / 太い線 |
| `border-dashed` / `border-dotted` / `border-double` | 破線 / 点線 / 二重線 |
| `border-[#C00000]` | 線の色 |
| `border-none` | 線を消す |

太さや色は、すぐ前に書いた場所に付きます。`border border-outer border-medium` は、細い格子を引いてから、外枠だけを太くします。

## 高さと幅 {#size}

| クラス | 効果 |
|---|---|
| `h-45` | 行の高さ（ポイント） |
| `w-20` | 列の幅（文字数） |

`<row>` の `height`、`<column>` の `width` と同じ数です。単位は書きません。

行の番号や列の文字が分からない所でも使えます。`{{#each}}` で増える行や、`address="A+2"` で置いた表に向いています。

- 付くのは、セルではなく、そのセルがある行と列です。列の幅は、同じ列にある、ほかの表にも効きます。
- 結合したセルに書くと、広がった行や列のそれぞれに付きます。
- `<table>` に書くと、表の全部の行と列に付きます。
- 同じ行や列に2つあるときは、大きいほうを使います。`<row>` と `<column>` に書いた数とも比べます。

## 改ページ {#break}

| クラス | 効果 |
|---|---|
| `break-before-page` | その行の前で、ページを分ける |

Excel の「改ページの挿入」と同じです。

- `<tr>` に書くと、その行の前で分かれます。
- `<table>` に書くと、表の前で分かれます。表の途中では分かれません。
- 1行目に書いても、何も起きません。

くり返す表を1ページずつに分けるときは、`{{#each}}` の中の表に `<table address="A+2" class="break-before-page">` と書きます。1つ目の表の前でも分かれます。

## シート見出しの色 {#tab}

| クラス | 効果 |
|---|---|
| `tab-[#C00000]` | シート見出しの色 |

`<sheet>` の `class` に書きます（`<sheet name="参照資料" class="tab-[#A6A6A6]">`）。`<sheet>` に、ほかのクラスは書けません。書くと、ログに残ります。

## 文字の一部だけ変える（span） {#span}

変えたい文字を、`<span>` で囲みます。

```xml
<cell address="A1">締切は<span class="text-[#C00000] font-bold">12月25日</span>です</cell>
```

使えるのは、[文字](#text)のクラスです。背景、線、位置は、セルに付けます。セルのクラスとぶつかったときは、`<span>` のほうを使います。

使えるのは、文字のセルだけです。数値、日付、式のセルでは、Excel が対応していません。数字だけの文字に付けるときは、セルに `type="text"` を書きます。

`<span>` の前後の空白や改行は、HTML と同じように、スペース1つになります。

## 名前を付けて使い回す（class と var） {#alias}

クラスの組み合わせには `<class>` で、色などの値1つには `<var>` で、名前を付けられます。

どちらも `<head>` の中に書きます。書けるのは、次の2か所です。

- `<book>` のすぐ下の `<head>`：ブック全体で使えます。
- `<component>` のすぐ下の `<head>`：その[コンポーネント](/components)の中だけで使えます。

次は、`<book>` に書いた例です。

```xml
<!-- 別名.xml -->
<book>
  <head>
    <var name="--main" value="#E2EEDA" />
    <class name="t-head" value="font-bold border bg-[--main]" />
    <class name="color-red" value="text-[#C00000]" />
  </head>
  <sheet name="別名">
    <table address="A1">
      <tr><th class="t-head">品名</th><th class="t-head">状態</th></tr>
      <tr><td>部品A</td><td class="color-red">在庫なし</td></tr>
    </table>
  </sheet>
</book>
```

`--main` の1行を直すと、`t-head` を付けた所の色が全部変わります。

### クラスの組み合わせ（class） {#class}

`class="t-head"` のように、ふつうのクラスと同じに書きます。`class="t-head border-medium"` のように並べると、後ろに書いたほうを優先します。

YAML の値から、名前を作ることもできます。`class="color-{{ item.color }}"` は、`color: red` のとき `color-red` になります。

### 値の名前（var） {#var}

名前は、`--` で始めます。使う所では、`[ ]` の中に書きます。

| 使う所 | 書き方 |
|---|---|
| 背景の色 | `bg-[--main]` |
| 文字の色と大きさ | `text-[--main]` |
| 線の色 | `border-[--main]` |
| 高さと幅 | `h-[--big]`、`w-[--big]` |

大きさ、高さ、幅に使う値は、単位を書かずに数だけにします（`<var name="--big" value="18" />`）。

コンポーネントでは、使う人が値を変えられる変数も作れます（[テーマの色を変えられるようにする](/components#var-default)）。

### 名前が見つからないとき {#alias-log}

`<head>` にない名前を使うと、ログに残します。
