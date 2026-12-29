| 中に書くもの | 出るもの |
|---|---|
| 文字 | そのままの文字。`&` は `&amp;` と書きます |
| [`<pagenumber/>`](/tags/pagenumber) | ページ番号 |
| [`<pagecount/>`](/tags/pagecount) | 全部のページ数 |
| [`<printdate/>`](/tags/printdate) | 印刷した日付 |
| [`<printtime/>`](/tags/printtime) | 印刷した時刻 |
| [`<filename/>`](/tags/filename) | ブックのファイル名 |
| [`<filepath/>`](/tags/filepath) | ブックのあるフォルダーの場所 |
| [`<sheetname/>`](/tags/sheetname) | シート名 |

タグとタグの間に空白だけを入れるときは、`&#160;` と書きます（`<printdate/>&#160;<printtime/>`）。

> [!NOTE] メモ
> ふつうのスペースだけだと、XML を読むときに消えます。`<pagenumber/> / <pagecount/>` のように、ほかの文字と一緒なら残ります。
