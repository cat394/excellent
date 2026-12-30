# \<book>

ブックを表すルート要素です。1つのブックに、1つだけ必要です。

```xml
<book>
  <head>…</head>
  <sheet name="sheet1">…</sheet>
</book>
```

## 属性

ありません。

## 許可する内容

- 1つの [`<head>`](/tags/head)（省略可）
- 1つ以上の [`<sheet>`](/tags/sheet)。[`type="chart"`](/tags/sheet#chart) だけのブックは作れません

## メモ

- シートは、書いた順に並びます。
- ブックのファイル名は、「ブックを作る」で選んだファイルの名前と同じです。
- ルート要素が `<book>` でないとき、`<sheet>` が1つもないときは、ブックを作らずに中止します。

## 例

```xml
<book>
  <head>
    <!-- ブック全体で使う設定 -->
  </head>
  <sheet name="sheet1">
    <cell address="A1">cell1</cell>
  </sheet>
  <sheet name="sheet2">
    <cell address="A1">cell2</cell>
  </sheet>
</book>
```
