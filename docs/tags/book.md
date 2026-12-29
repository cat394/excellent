# \<book>

ブックです。いちばん外側に、1つだけ書きます。

```xml
<book>
  <head>
    <var name="--main" value="#E2EEDA" />
  </head>
  <sheet name="見積書">…</sheet>
  <sheet name="明細">…</sheet>
</book>
```

| 中に書くタグ | 書くもの |
|---|---|
| [`<head>`](/tags/head) | ブック全体で使う設定 |
| [`<sheet>`](/tags/sheet) | シート。書いた順に並びます |
| `<price-sheet>` など | [コンポーネント](/tags/component) |

属性はありません。ブックの名前は、「ブックを作る」で選んだファイルの名前と同じになります。
