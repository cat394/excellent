# 印刷の設定（print）

シートの `<head>` に書きます。Excel の「ページ設定」です。

```xml
<print orientation="landscape" paper="a4" fit-width="1" title-rows="1:1">
  <footer>
    <center><pagenumber/> / <pagecount/> ページ</center>
  </footer>
</print>
```

| 属性 | 値 | 決めること |
|---|---|---|
| `orientation` | `portrait` / `landscape` | 縦 / 横 |
| `paper` | `a3` / `a4` / `a5` / `b4` / `b5` / `letter` / `legal` | 用紙。`b4` と `b5` は JIS |
| `fit-width` / `fit-height` | ページ数 | 横 / 縦を、何ページに収めるか。書かないほうは自動 |
| `scale` | `10` から `400` | 拡大・縮小（%） |
| `area` | `A1:F40` | 印刷する範囲 |
| `title-rows` / `title-columns` | `1:3` / `A:B` | どのページにも出す行 / 列 |
| `center` | `horizontal` / `vertical` | ページの中央に置く。両方はスペースで区切ります |
| `margin-top` / `margin-bottom` / `margin-left` / `margin-right` | cm | 余白 |
| `margin-header` / `margin-footer` | cm | 紙の端から、ヘッダー / フッターまで |

- 書いていないものは、Excel の初めの設定のままです。
- `scale` は、`fit-width` や `fit-height` と一緒に書けません。
- 一覧表には `fit-width="1"`、1枚のものには `fit-width="1" fit-height="1"` が向いています。
- 値に誤りがあるときや、プリンターが用紙に対応していないときは、その `<print>` を使わずに、ログに残します。

## ヘッダーとフッター {#header}

`<header>` と `<footer>` の中に、`<left>`、`<center>`、`<right>` を書きます。

| タグ | 入るもの |
|---|---|
| `<pagenumber/>` / `<pagecount/>` | ページ番号 / 全部のページ数 |
| `<printdate/>` / `<printtime/>` | 印刷した日付 / 時刻 |
| `<filename/>` / `<filepath/>` | ファイル名 / ファイルの場所 |
| `<sheetname/>` | シート名 |

- 文字の `&` は、`&amp;` と書きます。
- タグとタグの間に空白だけを入れるときは、`&#160;` と書きます（`<printdate/>&#160;<printtime/>`）。

> [!NOTE] メモ
> ふつうのスペースだけだと、XML を読むときに消えます。`<pagenumber/> / <pagecount/>` のように、ほかの文字と一緒なら残ります。
