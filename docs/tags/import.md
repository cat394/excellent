# \<import>

[コンポーネント](/tags/component)のファイルを読み込み、タグとして使えるようにします。ファイルの名前が、タグの名前になります。`<book>` か `<component>` の [`<head>`](/tags/head) に書きます。

```xml
<book>
  <head>
    <import src="components/list-sheet.xml" />
  </head>
  <list-sheet title="sheet1" items="{{ items }}" />
</book>
```

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| [`src`](/attributes/src) | [パス](/attributes/src) | `components/list-sheet.xml` | はい | コンポーネントのファイルの場所。書いたファイルのフォルダーから見る |
| `name` | [文字](/attributes/values#text) | `other-sheet` | | タグの名前。省略すると、ファイルの名前（`list-sheet.xml` なら `list-sheet`） |

## メモ

- タグの名前には、`-` を入れます。`<table>` のような、もとからあるタグと見分けるためです。使えるのは、半角の英数字と `-`、`_` で、英字で始めます。
- `name` は、同じ名前のファイルを2つ読み込むときに書きます。同じコンポーネントが別々の名前で呼ばれると分かりにくいので、ふつうは省略します。
- 使えるのは、`<import>` を書いたファイルの中だけです。コンポーネントの中で別のコンポーネントを使うときは、そのコンポーネントの `<head>` にも書きます。
- `src` がないとき、タグの名前に `-` がないとき、同じ名前が2つあるとき、ファイルが見つからないときは、ブックを作らずに中止します。`<import>` のないコンポーネントを使ったときも同じです。

## 例

コンポーネントの中で、別のコンポーネントを使います。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <!-- list-sheet.xml と同じフォルダーにある -->
    <import src="list-row.xml" />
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

同じ名前のファイルを、2つ使います。

```xml
<book>
  <head>
    <import src="components/list-sheet.xml" />
    <import name="other-sheet" src="other/list-sheet.xml" />
  </head>
  <list-sheet items="{{ items }}" />
  <other-sheet items="{{ items }}" />
</book>
```
