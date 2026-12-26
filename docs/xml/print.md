# 印刷の設定（print）

シートの `<head>` に書くと、Excel の「ページ設定」を設定します。書いていない属性は、Excel の初期設定のままです。

```xml
<sheet name="明細">
  <head>
    <print area="A1:F40" orientation="landscape" paper="a4" fit-width="1" title-rows="1:3" center="horizontal" />
  </head>
  …
</sheet>
```

| 属性 | 値 | Excel の「ページ設定」 |
|---|---|---|
| `area` | `A1:F40` | シート → 印刷範囲 |
| `orientation` | `portrait`（縦）/ `landscape`（横） | ページ → 印刷の向き |
| `paper` | `a3` / `a4` / `a5` / `b4` / `b5` / `letter` / `legal` | ページ → 用紙サイズ（`b4` / `b5` は JIS） |
| `scale` | `10` から `400`（%） | ページ → 拡大/縮小 |
| `fit-width` / `fit-height` | ページ数（`1` から） | ページ → 次のページ数に合わせて印刷（横 × 縦）。片方だけ書くと、もう一方は自動 |
| `title-rows` / `title-columns` | `1:3` / `A:B` | シート → タイトル行・タイトル列 |
| `margin-top` / `margin-bottom` / `margin-left` / `margin-right` | cm | 余白 → 上・下・左・右 |
| `margin-header` / `margin-footer` | cm | 余白 → ヘッダー・フッター（紙の端からの位置） |
| `center` | `horizontal` / `vertical`（両方はスペースで区切る） | 余白 → ページ中央（水平・垂直） |

**ヘッダーとフッター**は、`<print>` の中に `<header>` と `<footer>` を書き、その中に `<left>`、`<center>`、`<right>`（Excel の「ヘッダーの編集」の左側・中央部・右側）を書きます。書いていない場所は空のままです。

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

| タグ | 入るもの（Excel の記号） |
|---|---|
| `<pagenumber/>` | ページ番号（`&P`） |
| `<pagecount/>` | 総ページ数（`&N`） |
| `<printdate/>` / `<printtime/>` | 印刷した日付・時刻（`&D` / `&T`） |
| `<filename/>` / `<filepath/>` | ファイル名・ファイルの場所（`&F` / `&Z`） |
| `<sheetname/>` | シート名（`&A`） |

- 文字の `&` は `&amp;` と書きます（XML の決まり）。Excel の記号にはならず、そのまま `&` が出ます。
- タグとタグの間のスペースは、`&#160;` で書きます（`<printdate/>&#160;<printtime/>`）。スペースだけの文字は、XML を読むときに字下げとみなされて消えるためです。`<pagenumber/> / <pagecount/>` のように、ほかの文字と一緒なら、スペースもそのまま残ります。

- `scale` と `fit-width` / `fit-height` は、どちらか一方だけ書けます。
- よく使う形: 一覧表は `fit-width="1"`（列を横1ページに収め、行は次のページへ続く）、見積書は `fit-width="1" fit-height="1"`（1ページに収める）。
- 値に誤りがあるときや、プリンターが対応していない用紙のときは、ログに残し、その `<print>` の設定はしません。
