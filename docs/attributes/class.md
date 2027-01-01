# class

見た目を表す言葉（クラス）を、スペースで区切って並べます。`<table>`、`<tr>`、`<cell>`、`<th>`、`<td>` に書けます。

```xml
<sheet name="sheet1">
  <cell address="A1" class="font-bold bg-[#E2EEDA]">cell1</cell>
</sheet>
```

文字の一部だけを変えるときは [`<span>`](/tags/span)、組み合わせに名前を付けるときは [`<class>`](/tags/class) を参照してください。`<sheet>`、`<callout>`、グラフのタグで使えるクラスは、それぞれのタグのページを参照してください。

`…` の所は、右の「内容」の決まりで、自由に書けます。ほかは、表のとおりに書きます。

## 文字 {#text}

| クラス | 例 | 内容 |
|---|---|---|
| `font-bold` | | 太字 |
| `italic` | | 斜体 |
| `underline` | | 下線 |
| `line-through` | | 取り消し線 |
| `font-normal` | | 太字をやめる |
| `not-italic` | | 斜体をやめる |
| `no-underline` | | 下線をやめる |
| `text-…` | `text-11`、`text-10.5` | 大きさ。1から409までの[数](/attributes/values#number)（ポイント） |
| `text-[…]` | `text-[#1F4E79]` | [色](/attributes/values#color) |
| `font-[…]` | `font-[Yu_Gothic_UI]` | フォントの名前。スペースは `_` で書く |

## 位置と背景 {#align}

| クラス | 例 | 内容 |
|---|---|---|
| `text-left` | | 横の左 |
| `text-center` | | 横の中央 |
| `text-right` | | 横の右 |
| `align-top` | | 縦の上 |
| `align-middle` | | 縦の中央 |
| `align-bottom` | | 縦の下 |
| `wrap` | | 折り返して表示する |
| `shrink` | | 縮小して表示する |
| `bg-[…]` | `bg-[#E2EEDA]` | 背景の[色](/attributes/values#color) |

## 線 {#border}

| クラス | 例 | 内容 |
|---|---|---|
| `border` | | 格子 |
| `border-outer` | | 外枠だけ |
| `border-t` | | 上だけ |
| `border-b` | | 下だけ |
| `border-l` | | 左だけ |
| `border-r` | | 右だけ |
| `border-none` | | 線を消す |
| `border-medium` | | 中くらいの太さ |
| `border-thick` | | 太い線 |
| `border-dashed` | | 破線 |
| `border-dotted` | | 点線 |
| `border-double` | | 二重線 |
| `border-[…]` | `border-[#C00000]` | 線の[色](/attributes/values#color) |

太さ、種類、色は、すぐ前に書いた場所の線に付きます。`border border-outer border-medium` は、細い格子と、中くらいの外枠です。

## 高さと幅 {#size}

| クラス | 例 | 内容 |
|---|---|---|
| `h-…` | `h-45` | 行の高さ。0から409までの[数](/attributes/values#number)（ポイント） |
| `w-…` | `w-20` | 列の幅。0から255までの[数](/attributes/values#number)（文字数） |

- そのセルがある行と列の、全体に付きます。
- 結合したセルでは、広がった行や列のそれぞれに付きます。`<table>` に書くと、全部の行と列に付きます。
- 2つあるときは、大きいほうを使います。`<row>` と `<column>` の数とも比べます。

## 改ページとシート見出し {#break}

| クラス | 例 | 書く所 | 内容 |
|---|---|---|---|
| `break-before-page` | | 表、行、セル | その行の前で改ページする。`<table>` では、表の前だけ |
| `tab-[…]` | `tab-[#C00000]` | `<sheet>` | シート見出しの[色](/attributes/values#color) |

`break-before-page` は、1行目に付けても何も起きません。

## メモ

- `<table>`、`<tr>`、セルの順に付けます。同じ設定がぶつかると、内側のものになります。
- 1つの `class` の中でぶつかると、後ろに書いたものになります。
- `[…]` の中には、[`<var>`](/tags/var) の名前も書けます。
- 表、行、セルで、ここにないクラスを書くと、無視してログに残します。
- 太さ、種類、色の前に、線の場所がないときも、無視してログに残します。
