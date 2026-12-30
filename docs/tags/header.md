# \<header>

ヘッダーです。印刷したページの上に、文字やページ番号などを出します。[`<print>`](/tags/print) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <header>
        <center>text1</center>
      </header>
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
- 紙の上の端からの長さは、`<print>` の `margin-header` で決めます。
- ほかのタグを書くと、`<print>` の設定を全部使わずに、ログに残します。

## 例

```xml
<sheet name="sheet1">
  <head>
    <print>
      <header>
        <left>text1</left>
        <right><printdate/></right>
      </header>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```
