# コンポーネント内で別のコンポーネントを使う

コンポーネントの `<head>` にも `<import>` を書けます。

```xml
<!-- components/title-cell.xml -->
<component>
  <cell address="A1" class="font-bold">{{ text }}</cell>
</component>
```

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <!-- 同じフォルダーにあるので、ファイルの名前だけ -->
    <import src="title-cell.xml"/>
  </head>
  <sheet name="{{ title }}">
    <title-cell text="{{ title }}"/>
    <cell address="A2">cell1</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  <list-sheet title="sheet1"/>
</book>
```

- `<import>` の `src` は、`<import>` を書いたファイルから見た場所です。
- `<import>` で使えるようになるのは、書いたファイルの中だけです。`book.xml` で `<title-cell>` を使うには、`book.xml` にも `<import>` を書きます。
- 自分自身は使えません。

詳しくは、[`<import>`](/tags/import)を参照してください。
