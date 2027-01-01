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
  {{import 'components/list-sheet.xml'}}

  <list-sheet title="sheet1"/>
  <list-sheet title="sheet2"/>
</book>
```

- ファイルの名前が、タグの名前になります。名前には `-` を入れます。
- コンポーネントには、使う所に書けるタグを書きます。`<book>` の中で使うなら `<sheet>`、`<sheet>` の中で使うなら `<table>` や `<cell>`、`<table>` の中で使うなら `<tr>` です。

詳しくは、[`<component>`](/tags/component)と [import宣言](/template/import)を参照してください。

## 注意事項 {#notes}

ファイルの名前に `-` がないと、エラーで止まります。

```xml
<!-- book.xml -->
<book>
  <!-- components/listsheet.xml に、- がない -->
  {{import 'components/listsheet.xml'}}

  <listsheet title="sheet1"/>
</book>
```

```text
コンポーネントの名前には、ハイフン(-)を入れてください: listsheet
```

import宣言を書き忘れても、エラーで止まります。

```xml
<!-- book.xml -->
<book>
  <!-- import宣言がない -->
  <list-sheet title="sheet1"/>
</book>
```

```text
<list-sheet>の{{import}}がありません。
```
