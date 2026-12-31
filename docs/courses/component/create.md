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
    <!-- 失敗する例。ファイルの名前に - がないので、エラーで止まる
    <import src="components/list.xml"/>
    -->
  </head>
  <list-sheet title="sheet1"/>
  <list-sheet title="sheet2"/>
  <!-- 失敗する例。<import> を書いていないので、エラーで止まる
  <other-sheet title="sheet3"/>
  -->
</book>
```

- ファイルの名前が、タグの名前になります。名前には `-` を入れます。
- コンポーネントには、使う所に書けるタグを書きます。`<book>` の中で使うなら `<sheet>`、`<sheet>` の中で使うなら `<table>` や `<cell>`、`<table>` の中で使うなら `<tr>` です。
- 失敗する例は、エラーで止まってブックができないので、コメントにしてあります。エラーの文は、次のとおりです。

```text
コンポーネントの名前には、ハイフン(-)を入れてください: list
<other-sheet>の<import>がありません。
```

詳しくは、[`<component>`](/tags/component)と[`<import>`](/tags/import)を参照してください。
