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

## 中に書くタグ

| タグ | 内容 |
|---|---|
| [`<head>`](/tags/head) | ブック全体で使う設定。省略できる |
| [`<sheet>`](/tags/sheet) | シート。1つ以上必要 |
| `<list-sheet>` など | [`<import>`](/tags/import) で名前を付けた[コンポーネント](/tags/component) |

## メモ

- シートは、書いた順に並びます。
- ルート要素が `<book>` でないとき、`<sheet>` が1つもないときは、ブックを作らずに中止します。
- ブックのファイル名は、「ブックを作る」で選んだファイルの名前と同じです。

## 例

シートが2枚のブックです。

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
