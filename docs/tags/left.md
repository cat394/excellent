# \<left>

ヘッダーとフッターの、左に出すものを書きます。[`<header>`](/tags/header) と [`<footer>`](/tags/footer) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <header>
        <left>text1</left>
      </header>
    </print>
  </head>
  …
</sheet>
```

## 属性

ありません。

## 中に書くもの

<!--@include: ../parts/header-text.md-->

## メモ

<!--@include: ../parts/header-memo.md-->

## 例

シート名を出します。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <left><sheetname/></left>
      </footer>
    </print>
  </head>
  …
</sheet>
```
