# コンポーネントを作って読み込む

同じ形のシートや表を別の XML ファイルに書き、タグとして何度も使えます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <cell address="A1">cell1</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml。sheet1 と sheet2 の2枚のシートができる -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  <list-sheet title="sheet1"/>
  <list-sheet title="sheet2"/>
</book>
```

- ファイルの名前が、タグの名前になります。名前には `-` を入れます。
- コンポーネントには、使う所に書けるタグを書きます。`<book>` の中で使うなら `<sheet>`、`<sheet>` の中で使うなら `<table>` や `<cell>`、`<table>` の中で使うなら `<tr>` です。

詳しくは、[`<component>`](/tags/component)と[`<import>`](/tags/import)を参照してください。
