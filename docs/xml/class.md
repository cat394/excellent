# クラス

見た目を表す言葉を、スペースで区切って `class` に並べます。

```xml
<tr class="font-bold text-center bg-[#E2EEDA]">
```

表、行、セルに書けます。ぶつかったときは、内側を使います。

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

## 文字の一部だけ変える（span） {#span}

```xml
<cell address="A1">締切は<span class="text-[#C00000]">12月25日</span>です</cell>
```

- 使えるのは、[文字](#text)のクラスです。セルのクラスより優先します。
- 数字だけの文字に使うときは、セルに `type="text"` を書きます。
- 前後の空白や改行は、スペース1つになります。

> [!NOTE] メモ
> 数値、日付、式のセルでは使えません。Excel が、文字の一部の見た目を変えられるのは、文字のセルだけだからです。


## 名前を付ける（class と var） {#alias}

クラスの組み合わせは `<class>` で、値1つは `<var>` で名前を付けます。

```xml
<head>
  <var name="--main" value="#E2EEDA" />
  <class name="t-head" value="font-bold border bg-[--main]" />
</head>
```

```xml
<th class="t-head">品名</th>
```

`<book>` の `<head>` に書くとブック全体で、`<component>` の `<head>` に書くと[その中だけ](/components#scope)で使えます。

- `<class>` は、ほかのクラスと並べられます。後ろに書いたほうを優先します。
- `<var>` の名前は、`--` で始めます。`bg-[--main]`、`text-[--main]`、`border-[--main]`、`h-[--big]`、`w-[--big]` の形で使います。大きさには、数だけを書きます（`value="18"`）。
- YAML の値から名前を作れます（`class="color-{{ item.color }}"`）。
- `<head>` にない名前を使うと、ログに残します。
- コンポーネントでは、[使う人が変えられる変数](/components#var-default)も作れます。

> [!NOTE] メモ
> XML のコメントの中に、`--main` は書けません。コメントには、`--` を付けずに `<!-- main は見出しの色 -->` と書きます（[理由](/caveats#comment)）。
