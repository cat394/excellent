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

## 注意事項 {#notes}

`<import>` の `src` を `book.xml` から見た場所で書くと、エラーで止まります。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <!-- components/components/title-cell.xml を探す -->
    <import src="components/title-cell.xml"/>
  </head>
  <sheet name="{{ title }}">
    <title-cell text="{{ title }}"/>
  </sheet>
</component>
```

```text
コンポーネントが見つかりません: …\components\components\title-cell.xml
```

コンポーネントの中で読み込んだタグを `book.xml` で使っても、エラーで止まります。

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  <sheet name="sheet1">
    <!-- title-cell の <import> が、book.xml にない -->
    <title-cell text="cell1"/>
  </sheet>
</book>
```

```text
<title-cell>の<import>がありません。
```
