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
  <cell address="A1">cell1</cell>
</sheet>
```

## 属性

ありません。

## 許可する内容

- 1つの [`<left>`](/tags/left)（省略可）
- 1つの [`<center>`](/tags/center)（省略可）
- 1つの [`<right>`](/tags/right)（省略可）

## メモ

- 文字は、直接には書けません。`<left>`、`<center>`、`<right>` の中に書きます。
- 紙の下の端からの長さは、`<print>` の `margin-footer` で決めます。
- ほかのタグを書くと、`<print>` の設定を全部使わずに、ログに残します。

## 例

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <left><sheetname/></left>
        <!-- 1 / 3 のように出す -->
        <center><pagenumber/> / <pagecount/></center>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```
