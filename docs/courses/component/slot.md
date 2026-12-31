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
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  <list-sheet title="sheet1">
    <cell address="A2">cell1</cell>
  </list-sheet>
  <list-sheet title="sheet2">
    <table address="A3">
      <tr><td>cell2</td></tr>
    </table>
  </list-sheet>
</book>
```

- 中身には、`<slot/>` の所に書けるタグを書きます。`<sheet>` の中の `<slot/>` には、[`<head>`](/tags/head) も入れられます。
- 中身では、中身を書いたファイル（`book.xml`）の値と、`<class>` などの名前を使います。`list-sheet.xml` のものは使えません。[例](/courses/component/scope#slot)

詳しくは、[`<slot>`](/tags/slot)を参照してください。

## 注意事項 {#notes}

`<slot/>` がないコンポーネントに中身を書いても、中身は入りません。ログにも残りません。

```xml
<!-- components/title-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <!-- <slot/> がない -->
    <cell address="A1" class="font-bold">{{ title }}</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/title-sheet.xml"/>
  </head>
  <title-sheet title="sheet1">
    <!-- 入らない -->
    <cell address="A2">cell1</cell>
  </title-sheet>
</book>
```

中身で、入れる先のコンポーネントの値や `<class>` を使ったときは、[`<slot/>` の中身](/courses/component/scope#slot)を参照してください。
