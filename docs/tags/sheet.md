# \<sheet>

シートを表します。`<book>` か `<component>` の中に書きます。

```xml
<book>
  <sheet name="sheet1" class="tab-[#C00000]">
    <head>…</head>
    <cell address="A1">cell1</cell>
    <table address="A3">…</table>
  </sheet>
</book>
```

## 属性

| 属性 | 値 | 必須 | 内容 |
|---|---|---|---|
| `name` | 文字 | はい | シートの名前 |
| `class` | `tab-[#C00000]` | | シート見出しの色 |

## 中に書くタグ

| タグ | 内容 |
|---|---|
| [`<head>`](/tags/head) | 列の幅、行の高さ、ウィンドウ枠の固定、印刷の設定 |
| [`<cell>`](/tags/cell) | 1つのセル |
| [`<table>`](/tags/table) | 表 |
| [`<img>`](/tags/img) | 画像 |
| [`<chart>`](/tags/chart) | グラフ |

## メモ

- `name` がないとき、ほかのシートと同じとき、Excel がシート名として受け付けないとき（32文字以上、`/` や `?` など）は、ブックを作らずに中止します。
- `class` に書けるのは `tab-[…]` だけです。ほかのクラスは無視します。
- `<cell>` と `<table>` は、書いた順に書き込みます。重なったセルは、後に書いたほうになります。
- 画像とグラフは、書いた場所に関係なく、行の高さと列の幅が決まった後に置きます。
- 書けないタグは、使わずにログに残します。

## 例

リストの項目ごとに、シートを1枚ずつ作ります。

```xml
<book>
  {{#each items as item}}
  <sheet name="{{ item.name }}">
    <cell address="A1">{{ item.value }}</cell>
  </sheet>
  {{/each}}
</book>
```
