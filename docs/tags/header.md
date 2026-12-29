# \<header>、\<footer>

印刷したページの上と下に出る、ヘッダーとフッターです。[`<print>`](/tags/print) の中に書きます。

```xml
<print>
  <header>
    <right><printdate/></right>
  </header>
  <footer>
    <center><pagenumber/> / <pagecount/> ページ</center>
  </footer>
</print>
```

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
