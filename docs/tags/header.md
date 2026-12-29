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
- 紙の上の端からの長さは、`<print>` の `margin-header` で決めます。

## 例

左と右に出します。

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
  …
</sheet>
```
