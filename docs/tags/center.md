# \<center>

ヘッダーとフッターの、中央に出すものを書きます。[`<header>`](/tags/header) と [`<footer>`](/tags/footer) の中に書きます。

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

## 許可する内容

<!--@include: ../parts/header-text.md-->

## メモ

<!--@include: ../parts/header-memo.md-->

## 例

`1 / 3` のように出します。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><pagenumber/> / <pagecount/></center>
      </footer>
    </print>
  </head>
  …
</sheet>
```
