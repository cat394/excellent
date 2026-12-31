# コンポーネント内だけの \<class> と \<var> を作る

コンポーネントの `<head>` に書いた `<class>` と `<var>` は、そのファイルの中だけで使えます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <var name="--main" value="#FBEBD3"/>
    <class name="t-list" value="text-center bg-[--main]"/>
  </head>
  <sheet name="{{ title }}">
    <!-- うすい茶色の真ん中ぞろえ -->
    <cell address="A1" class="t-list">cell1</cell>
    <!-- book.xml の t-head の太字。背景は、このファイルで決めたうすい茶色 -->
    <cell address="A2" class="t-head">cell2</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
    <var name="--main" value="#E2EEDA"/>
    <class name="t-head" value="font-bold bg-[--main]"/>
  </head>
  <list-sheet title="sheet1"/>
  <sheet name="sheet2">
    <!-- うすい緑の太字。t-list は使えない -->
    <cell address="A1" class="t-head">cell3</cell>
  </sheet>
</book>
```

- `<book>` と同じ名前があるときは、コンポーネントのほうを使います。
- `<book>` の `<class>` の中の `[--main]` も、コンポーネントの `--main` になります。
- `<class>` と `<var>` の `value` に、`{{ }}` は書けません。

詳しくは、[スコープ](/scope)を参照してください。
