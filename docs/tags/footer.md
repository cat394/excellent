# \<footer>

フッターです。印刷したページの下に、文字やページ番号などを出します。[`<print>`](/tags/print) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><pagenumber/></center>
      </footer>
    </print>
  </head>
  …
</sheet>
```

## 属性

ありません。

## 中に書くタグ

| タグ | 出る場所 |
|---|---|
| [`<left>`](/tags/left) | 左 |
| [`<center>`](/tags/center) | 中央 |
| [`<right>`](/tags/right) | 右 |

## メモ

- 文字は、直接には書けません。`<left>`、`<center>`、`<right>` の中に書きます。
- ほかのタグを書くと、`<print>` の設定を全部使わずに、ログに残します。
- 紙の下の端からの長さは、`<print>` の `margin-footer` で決めます。

## 例

左と中央に出します。`1 / 3` のようになります。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <left><sheetname/></left>
        <center><pagenumber/> / <pagecount/></center>
      </footer>
    </print>
  </head>
  …
</sheet>
```
