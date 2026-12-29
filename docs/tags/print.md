# \<print>

印刷の設定です。Excel の「ページ設定」と同じです。シートの `<head>` に書きます。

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

| 中に書くタグ | 書くもの |
|---|---|
| [`<header>`](/tags/header) | ページの上に出すもの |
| [`<footer>`](/tags/footer) | ページの下に出すもの |

改ページは、[`break-before-page`](/attributes/class#break) です。
