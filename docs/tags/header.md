# \<header>

印刷したページの上に出る、ヘッダーです。[`<print>`](/tags/print) の中に書きます。

```xml
<print>
  <header>
    <left>株式会社A</left>
    <right><printdate/></right>
  </header>
</print>
```

| 中に書くタグ | 出る場所 |
|---|---|
| [`<left>`](/tags/left) | 左 |
| [`<center>`](/tags/center) | 中央 |
| [`<right>`](/tags/right) | 右 |

属性はありません。紙の端からの長さは、`<print>` の `margin-header` で決めます。
