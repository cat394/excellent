# \<import>

コンポーネントのファイルを読み、タグの名前を付けます。`<book>` か `<component>` の [`<head>`](/tags/head) に書きます。

```xml
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
  </head>
  <price-sheet title="売上" items="{{ sales }}" />
</book>
```

| 属性 | 決めること |
|---|---|
| `name` | タグの名前。`-` を入れます |
| [`src`](/attributes/src) | [コンポーネント](/tags/component)のファイルの場所 |

- `-` は、`<table>` のような、もとからあるタグと見分けるために入れます。
- `<component>` にも書けるので、コンポーネントの中で別のコンポーネントを使えます。
