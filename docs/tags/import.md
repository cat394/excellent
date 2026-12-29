# \<import>

コンポーネントのファイルに、タグの名前を付けます。`<book>` か `<component>` の [`<head>`](/tags/head) に書きます。

```xml
<book>
  <head>
    <import name="list-sheet" src="components/list-sheet.xml" />
  </head>
  <list-sheet title="sheet1" items="{{ items }}" />
</book>
```

## 属性

| 属性 | 値 | 必須 | 内容 |
|---|---|---|---|
| `name` | `list-sheet` | はい | タグの名前。`-` を入れる |
| [`src`](/attributes/src) | パス | はい | [コンポーネント](/tags/component)のファイルの場所。書いたファイルのフォルダーから見る |

## メモ

- `-` は、`<table>` のような、もとからあるタグと見分けるために入れます。
- 使えるのは、`<import>` を書いたファイルの中だけです。コンポーネントの中で別のコンポーネントを使うときは、そのコンポーネントの `<head>` にも書きます。
- `name` や `src` がないとき、`-` がないとき、同じ `name` が2つあるとき、ファイルが見つからないときは、ブックを作らずに中止します。`<import>` のないコンポーネントを使ったときも同じです。

## 例

コンポーネントの中で、別のコンポーネントを使います。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <!-- list-sheet.xml と同じフォルダーにある -->
    <import name="list-row" src="list-row.xml" />
    <param name="items" type="list" />
  </head>
  <sheet name="sheet1">
    <table address="A1">
      {{#each items as item}}
      <list-row name="{{ item.name }}" />
      {{/each}}
    </table>
  </sheet>
</component>
```

```xml
<!-- components/list-row.xml -->
<component>
  <head>
    <param name="name" />
  </head>
  <tr><td>{{ name }}</td></tr>
</component>
```
