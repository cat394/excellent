# \<slot/> で中身を受け取る

使う側がタグで囲んだ中身を、コンポーネントの `<slot/>` の所に入れます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <cell address="A1" class="font-bold">{{ title }}</cell>
    <slot/>
  </sheet>
</component>
```

```xml
<!-- components/title-sheet.xml。<slot/> がない -->
<component>
  <sheet name="{{ title }}">
    <cell address="A1" class="font-bold">{{ title }}</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
    <import src="components/title-sheet.xml"/>
  </head>
  <list-sheet title="sheet1">
    <cell address="A2">cell1</cell>
  </list-sheet>
  <list-sheet title="sheet2">
    <table address="A3">
      <tr><td>cell2</td></tr>
    </table>
  </list-sheet>
  <!-- 失敗する例。cell3 は入らない。
       title-sheet.xml に <slot/> がない -->
  <title-sheet title="sheet3">
    <cell address="A2">cell3</cell>
  </title-sheet>
</book>
```

- 中身には、`<slot/>` の所に書けるタグを書きます。`<sheet>` の中の `<slot/>` には、[`<head>`](/tags/head) も入れられます。
- `<slot/>` がないコンポーネントに中身を書いても、ログには残りません。
- 中身では、中身を書いたファイル（`book.xml`）の値と、`<class>` などの名前を使います。`list-sheet.xml` のものは使えません。[例](/courses/component/scope#slot)

詳しくは、[`<slot>`](/tags/slot)を参照してください。
