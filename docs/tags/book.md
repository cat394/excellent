# \<book>

ブックを表します。テンプレートのいちばん外側に、1つだけ書きます。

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
| [`<head>`](/tags/head) | ブック全体で使う設定 |
| [`<sheet>`](/tags/sheet) | シート。1つ以上書く |
| `<list-sheet>` など | [`<import>`](/tags/import) で名前を付けた[コンポーネント](/tags/component) |

## メモ

- シートは、書いた順に並びます。
- いちばん外側が `<book>` でないとき、`<sheet>` が1つもないときは、ブックを作らずに中止します。
- `<head>` と `<sheet>` のほかのタグは、ログに残さずに読み飛ばします。
- ブックのファイル名は、「ブックを作る」で選んだファイルの名前と同じです。

## 例

シートが2枚のブックです。`--main` は、どちらのシートでも使えます。

```xml
<book>
  <head>
    <var name="--main" value="#E2EEDA" />
  </head>
  <sheet name="sheet1">
    <cell address="A1" class="bg-[--main]">cell1</cell>
  </sheet>
  <sheet name="sheet2">
    <cell address="A1" class="bg-[--main]">cell2</cell>
  </sheet>
</book>
```
