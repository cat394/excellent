# スコープ

名前を使える範囲です。書いた所で決まります。

| 名前 | スコープ |
|---|---|
| `<book>` の [`<class>`](/tags/class)、[`<var>`](/tags/var)、[`<rule>`](/tags/rule)、[`<condition>`](/tags/condition) | ブック全体。コンポーネントの中も含む |
| `<component>` の `<class>`、`<var>`、`<rule>`、`<condition>` | そのファイルの中 |
| [`<import>`](/tags/import) で読み込んだタグ | そのファイルの中 |
| [YAML](/template/yaml) の値 | `<book>` のファイルの中 |
| [コンポーネントに渡した属性](/tags/component#attributes) | そのコンポーネントのファイルの中 |
| [`{{const}}`](/template/const) | 書いた所から、それを囲む `{{#each}}` か `{{#if}}` の終わりまで。囲むものがなければ、ファイルの終わりまで |
| [`{{#each}}`](/template/each) の `as` の後ろ | `{{/each}}` まで |
| セルと表の [`name`](/attributes/name) | そのシート。別のシートからは `='sheet1'!total` |

## 見た目と規則の名前

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml" />
    <class name="t-head" value="font-bold" />
    <class name="t-body" value="border" />
  </head>
  <!-- t-list は使えない -->
  <list-sheet />
</book>

<!-- 別のファイル: components/list-sheet.xml -->
<component>
  <head>
    <import src="title-cell.xml" />
    <class name="t-head" value="text-center" />
    <class name="t-list" value="bg-[#E2EEDA]" />
  </head>
  <sheet name="sheet1">
    <!-- title-cell の中では、t-list は使えない -->
    <title-cell />
    <!-- 両方にあるので、このファイルの text-center になる -->
    <cell address="A2" class="t-head">cell2</cell>
    <!-- book の border になる -->
    <cell address="A3" class="t-body">cell3</cell>
  </sheet>
</component>
```

- `<book>` と `<component>` に同じ名前があると、`<component>` のほうを使います。
- `<book>` の `<class>` を、`<var>` のあるコンポーネントで使うと、`<class>` の中の `[--main]` も、コンポーネントの `<var>` を優先します。
- コンポーネントの `<var>` は、公開した名前だけを外側から変えられます。[`<var>`](/tags/var#component) を参照してください。

## コンポーネントの中

- `<book>` から届くのは、`<class>`、`<var>`、`<rule>`、`<condition>` だけです。YAML の値、`{{const}}`、`{{#each}}` の名前は、属性で渡します。
- `<import>` は届きません。コンポーネントの中で別のコンポーネントを使うときは、そのファイルの `<head>` にも書きます。
- [`<slot />`](/tags/slot) に入れる中身のスコープは、中身を書いたファイルです。入れる先のコンポーネントの名前は使えません。
