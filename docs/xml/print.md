# 印刷の設定（print）

用紙の向きや、ページに収める大きさを決めます。Excel の「ページ設定」と同じものです。

シートの `<head>` に、`<print>` で書きます。

```xml
<!-- 明細.xml -->
<book>
  <sheet name="明細">
    <head>
      <print orientation="landscape" paper="a4" fit-width="1" title-rows="1:1" center="horizontal">
        <footer>
          <center><pagenumber/> / <pagecount/> ページ</center>
        </footer>
      </print>
    </head>
    <table address="A1" class="border">
      <tr class="font-bold bg-[#E2EEDA]"><th>No</th><th class="w-20">品名</th></tr>
      {{#each 100 as n}}
      <tr><td type="number">{{ n }}</td><td>部品{{ n }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`{{#each 100 as n}}` は、100行くり返す書き方です。

できたブックで Ctrl+P を押すと、A4 横の印刷プレビューが出ます。どのページにも、1行目の見出しと、ページ番号が付きます。

書いていない属性は、Excel の初めの設定のままです。

## よく使う形 {#common}

| 作るもの | 書き方 | どうなるか |
|---|---|---|
| 行の多い一覧表 | `fit-width="1"` | 列を横1ページに収め、行は次のページへ続ける |
| 見積書など、1枚のもの | `fit-width="1" fit-height="1"` | 全体を1ページに収める |

## 用紙と向き {#paper}

| 属性 | 値 | Excel の「ページ設定」 |
|---|---|---|
| `orientation` | `portrait`（縦）、`landscape`（横） | ページ → 印刷の向き |
| `paper` | `a3`、`a4`、`a5`、`b4`、`b5`、`letter`、`legal` | ページ → 用紙サイズ |

`b4` と `b5` は、JIS の大きさです。

## 大きさ {#scale}

| 属性 | 値 | Excel の「ページ設定」 |
|---|---|---|
| `fit-width` | 横のページ数（`1` から） | ページ → 次のページ数に合わせて印刷 |
| `fit-height` | 縦のページ数（`1` から） | 同じ |
| `scale` | `10` から `400`（%） | ページ → 拡大/縮小 |

`fit-width` だけを書くと、縦のページ数は自動で決まります。`fit-height` だけのときも同じです。

`scale` は、`fit-width` や `fit-height` と一緒には書けません。

## 印刷する範囲と、くり返す見出し {#area}

| 属性 | 値の例 | Excel の「ページ設定」 |
|---|---|---|
| `area` | `A1:F40` | シート → 印刷範囲 |
| `title-rows` | `1:3` | シート → タイトル行 |
| `title-columns` | `A:B` | シート → タイトル列 |

`title-rows` に書いた行は、どのページの上にも出ます。`title-columns` に書いた列は、どのページの左にも出ます。

## 余白と位置 {#margin}

| 属性 | 値 | Excel の「ページ設定」 |
|---|---|---|
| `margin-top`、`margin-bottom`、`margin-left`、`margin-right` | cm | 余白 → 上・下・左・右 |
| `margin-header`、`margin-footer` | cm | 余白 → ヘッダー・フッター |
| `center` | `horizontal`（左右）、`vertical`（上下） | 余白 → ページ中央 |

`margin-header` と `margin-footer` は、紙の端からの長さです。

`center` を両方にするときは、`center="horizontal vertical"` と書きます。

## ヘッダーとフッター {#header}

`<print>` の中に、`<header>` と `<footer>` を書きます。その中に、左なら `<left>`、中央なら `<center>`、右なら `<right>` を書きます。

```xml
<print fit-width="1">
  <header>
    <left>株式会社A</left>
    <right><printdate/></right>
  </header>
  <footer>
    <center><pagenumber/> / <pagecount/> ページ</center>
  </footer>
</print>
```

ページ番号や日付は、次のタグで入れます。

| タグ | 入るもの | Excel の記号 |
|---|---|---|
| `<pagenumber/>` | ページ番号 | `&P` |
| `<pagecount/>` | 全部のページ数 | `&N` |
| `<printdate/>` | 印刷した日付 | `&D` |
| `<printtime/>` | 印刷した時刻 | `&T` |
| `<filename/>` | ファイル名 | `&F` |
| `<filepath/>` | ファイルの場所 | `&Z` |
| `<sheetname/>` | シート名 | `&A` |

文字の `&` は、`&amp;` と書きます。Excel の記号にはならず、そのまま `&` と出ます。

2つのタグの間に空白だけを入れるときは、`&#160;` と書きます（`<printdate/>&#160;<printtime/>`）。ふつうのスペースだけだと、XML を読むときに消えるためです。`<pagenumber/> / <pagecount/>` のように、ほかの文字と一緒なら、スペースも残ります。

## うまくいかないとき {#log}

次のときは、その `<print>` の設定をせずにブックを作り、「ログ」シートに残します。

- 値に誤りがある
- プリンターが、その用紙に対応していない
