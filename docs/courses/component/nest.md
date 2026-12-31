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
    <!-- 失敗する例。エラーで止まる。
         components/components/title-cell.xml を探すから
    <import src="components/title-cell.xml"/>
    -->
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
  <!-- 失敗する例。エラーで止まる。
       title-cell の <import> が、book.xml にない
  <sheet name="sheet2">
    <title-cell text="cell2"/>
  </sheet>
  -->
</book>
```

- `<import>` の `src` は、`<import>` を書いたファイルから見た場所です。
- `<import>` で使えるようになるのは、書いたファイルの中だけです。`book.xml` で `<title-cell>` を使うには、`book.xml` にも `<import>` を書きます。
- 自分自身は使えません。
- 失敗する例は、エラーで止まってブックができないので、コメントにしてあります。エラーの文は、次のとおりです。

```text
コンポーネントが見つかりません: …\components\components\title-cell.xml
<title-cell>の<import>がありません。
```

詳しくは、[`<import>`](/tags/import)を参照してください。
