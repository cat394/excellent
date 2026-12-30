# class

見た目を表す言葉（クラス）を、スペースで区切って並べます。

```xml
<tr class="font-bold text-center bg-[#E2EEDA]">
```

`<table>`、`<tr>`、`<cell>`、`<th>`、`<td>` に書けます。ぶつかったときは、内側を使います。

文字の一部だけを変えるときは [`<span>`](/tags/span)、組み合わせに名前を付けるときは [`<class>`](/tags/class) を使います。`<sheet>` とグラフのタグで使えるクラスは、それぞれのタグのページを参照してください。

## 文字 {#text}

| クラス | 効果 |
|---|---|
| `font-bold` / `italic` | 太字 / 斜体 |
| `underline` / `line-through` | 下線 / 取り消し線 |
| `font-normal` / `not-italic` / `no-underline` | 太字・斜体・下線をやめる |
| `text-11` | 大きさ（ポイント）。`text-10.5` も書けます |
| `text-[#1F4E79]` | 色 |
| `font-[メイリオ]` | フォント。スペースは `_` で書きます（`font-[Yu_Gothic_UI]`） |

## 位置と背景 {#align}

| クラス | 効果 |
|---|---|
| `text-left` / `text-center` / `text-right` | 横の位置 |
| `align-top` / `align-middle` / `align-bottom` | 縦の位置 |
| `wrap` / `shrink` | 折り返して表示 / 縮小して表示 |
| `bg-[#E2EEDA]` | 背景の色 |

## 線 {#border}

| クラス | 効果 |
|---|---|
| `border` / `border-outer` | 格子 / 外枠だけ |
| `border-t` / `border-b` / `border-l` / `border-r` | 上・下・左・右だけ |
| `border-medium` / `border-thick` | 中くらい / 太い |
| `border-dashed` / `border-dotted` / `border-double` | 破線 / 点線 / 二重線 |
| `border-[#C00000]` / `border-none` | 色 / 線を消す |

太さや色は、すぐ前に書いた場所に付きます。`border border-outer border-medium` は、細い格子と、中くらいの外枠です。

## 高さと幅 {#size}

| クラス | 効果 |
|---|---|
| `h-45` | 行の高さ（ポイント） |
| `w-20` | 列の幅（文字数） |

- そのセルがある行と列の、全体に付きます。
- 結合したセルでは、広がった行や列のそれぞれに付きます。`<table>` に書くと、全部の行と列に付きます。
- 2つあるときは、大きいほうを使います。`<row>` と `<column>` の数とも比べます。

## 改ページとシート見出し {#break}

| クラス | 効果 | 書く所 |
|---|---|---|
| `break-before-page` | その行の前で改ページ。`<table>` では、表の前だけ | 表、行、セル |
| `tab-[#C00000]` | シート見出しの色 | `<sheet>` |

`<sheet>` に書けるクラスは、`tab-[…]` だけです。`break-before-page` は、1行目に付けても何も起きません。
