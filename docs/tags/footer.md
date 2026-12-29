# \<footer>

印刷したページの下に出る、フッターです。[`<print>`](/tags/print) の中に書きます。

```xml
<print>
  <footer>
    <center><pagenumber/> / <pagecount/> ページ</center>
  </footer>
</print>
```

| 中に書くタグ | 出る場所 |
|---|---|
| [`<left>`](/tags/left) | 左 |
| [`<center>`](/tags/center) | 中央 |
| [`<right>`](/tags/right) | 右 |

属性はありません。紙の端からの長さは、`<print>` の `margin-footer` で決めます。
