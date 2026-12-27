# クラス

`class` に、見た目を表す言葉をスペースで区切って並べます。次のコードは、そのまま保存して試せます。

```xml
<!-- 見た目.xml -->
<book>
  <sheet name="見た目" class="tab-[#1F4E79]">
    <cell address="A1" class="font-bold text-16 text-[#1F4E79]">売上のまとめ</cell>
    <table address="A3" class="border border-outer border-medium">   <!-- 細い格子と、太い外枠 -->
      <tr class="font-bold text-center bg-[#DDEBF7] h-24"><th class="w-20">品名</th><th class="w-12">金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
      <tr class="text-[#C00000]"><td>部品B</td><td type="number" format="#,##0">-800</td></tr>
    </table>
  </sheet>
</book>
```

見出しの行は青い背景の太字、部品Bの行は赤い文字になります。

## クラスの一覧

| クラス | 効果 |
|---|---|
| `font-bold` / `italic` | 太字 / 斜体 |
| `underline` / `line-through` | 下線 / 取り消し線 |
| `font-normal` / `not-italic` / `no-underline` | 太字・斜体・下線にしない（表の行に付けたものを、セルで打ち消すときなど） |
| `font-[メイリオ]` | フォント名。スペースは `_` で書きます（`font-[Yu_Gothic_UI]`） |
| `text-left` / `text-center` / `text-right` | 横の位置 |
| `align-top` / `align-middle` / `align-bottom` | 縦の位置 |
| `wrap` | 折り返して全体を表示 |
| `shrink` | 縮小して全体を表示 |
| `bg-[#DDEBF7]` / `text-[#1F4E79]` | 背景色 / 文字の色 |
| `text-11` | 文字の大きさ（ポイント。Excel の「フォント サイズ」に出る数値）。`text-10.5` のように小数も書けます |
| `h-45` / `w-20` | 行の高さ（ポイント）/ 列の幅（文字数）。`<row height>`・`<column width>` と同じ数です |
| `border` / `border-outer` | 格子 / 外枠だけ |
| `border-t` / `-b` / `-l` / `-r` | 上・下・左・右だけ |
| `border-medium` / `border-thick` | 中くらい / 太い線 |
| `border-dashed` / `-dotted` / `-double` | 破線・点線・二重線 |
| `border-[#C00000]` / `border-none` | 線の色 / 線を消す |
| `break-before-page` | その行の前で改ページ（Excel の「改ページの挿入」） |
| `tab-[#C00000]` | シート見出しの色（`<sheet>` に書く） |

- 表では「表 → 行 → セル」の順に付け、内側が優先です。
- 罫線は書いた順に付けます。太さ・種類・色は、直前の位置（`border`、`border-t` など）に付きます。`class="border border-outer border-medium"` は、細い格子を引いて外枠だけを太くします。
- 数のクラス（`text-`、`h-`、`w-`）には、単位を書きません。
- `h-` と `w-` は、セルではなく、そのセルがある行と列に付きます。
  - 結合したセルでは、広がるそれぞれの行・列に付きます。`<table>` に書くと、表の全部の行・列に付きます。
  - 行の番号や列の文字が分からないところ（`{{#each}}` で増える行や列、`address="A+2"` で置いた表）でも使えます。
  - 同じ行や列に、高さや幅が2つあるときは、大きいほうを使います。`<head>` の `<row>` と `<column>` も数に入れます。
  - 列の幅は、同じ列にある、ほかの表にも効きます。
- `break-before-page` は、そのセルや表の一番上の行の前で改ページします。
  - `<tr>` なら、その行の前です。`<table>` なら表の一番上の行の前だけで、表の中には入りません。
  - 行の番号が分からないところでも使えます。`{{#each}}` の中の `<table address="A+2" class="break-before-page">` は、繰り返すそれぞれの表の前で改ページします（1つ目の表の前にも入ります）。
  - 1行目に付けても、何もしません。
- `tab-[…]` は、`<sheet>` の `class` に書きます（`<sheet name="参照資料" class="tab-[#A6A6A6]">`）。`<class>` の別名と `[--名前]` の変数も使えます。`<sheet>` に、ほかのクラスは書けません（ログに残します）。

## 文字の一部の書式（span） {#span}

セルの文字の一部だけ、色や太さを変えるときは、HTML と同じように `<span class="…">` で囲みます。

```xml
<cell address="A1">締切は<span class="text-[#C00000] font-bold">12月25日</span>です</cell>
```

- 使えるのは文字のクラス（太字、斜体、下線、取り消し線、フォント名、文字の色と大きさ）です。背景色、罫線、位置はセルに付けます。別名と変数も使えます。
- セルのクラスより `<span>` を優先します。
- 文字のセルだけで使えます。数値、日付、数式のセルは、Excel が文字の一部の書式に対応していません。数字だけの文字に付けるときは、セルに `type="text"` を書きます。
- `<span>` の前後の空白や改行は、HTML と同じようにスペース1つになります。

## クラスの別名（class）と変数（var） {#alias}

`<book>` の `<head>` に書くと、全体で使えます。

```xml
<!-- 別名.xml -->
<book>
  <head>
    <var name="--brand" value="#1F4E79" />
    <class name="t-head" value="font-bold bg-[#DDEBF7] border border-[--brand]" />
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

色を変えるときは、`--brand` の1行を直すだけで、使っている所が全部変わります。

- `<class>` はクラスの組み合わせに名前を付けます。`class="t-head border"` のように並べると、後ろが優先です。
- `<var>` の名前は `--` で始めます。`bg-[--名前]`、`text-[--名前]`、`border-[--名前]`、`h-[--名前]`、`w-[--名前]` と書いて使います。文字の大きさ・高さ・幅の変数は、単位を書かずに数だけにします（`<var name="--big" value="18" />`）。
- YAML の値から、別名の名前を作れます（`class="color-{{ item.color }}"` は、`color: red` のとき `color-red`）。
- 定義していない名前を使ったときは、ログに残します。
- コンポーネントで、使う人が値を変えられる変数にするときは `default` を書きます（[テーマの色を変えられるようにする](/components#var-default)）。
