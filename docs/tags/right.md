# \<right>

ヘッダーとフッターの、右に出すものを書きます。[`<header>`](/tags/header) と [`<footer>`](/tags/footer) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <header>
        <right>text1</right>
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

`2027/1/31 9:30` のように出します。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <right><printdate/>&#160;<printtime/></right>
      </footer>
    </print>
  </head>
  …
</sheet>
```
