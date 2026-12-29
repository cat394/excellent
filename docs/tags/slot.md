# \<slot>

コンポーネントの中で、使う側がタグの中に書いたものを入れる所です。外側の形をそろえて、中身だけを変えるときに使います。`<component>` の中に書きます。

```xml
<!-- components/slot-sheet.xml -->
<component>
  <sheet name="sheet1">
    <cell address="A1">cell1</cell>
    <slot />
  </sheet>
</component>
```

```xml
<!-- 使う側。<cell address="A2"> が、<slot /> の所に入る -->
<book>
  <head>
    <import name="slot-sheet" src="components/slot-sheet.xml" />
  </head>
  <slot-sheet>
    <cell address="A2">cell2</cell>
  </slot-sheet>
</book>
```

## 属性

ありません。

## メモ

- `<slot />` と書きます。`<slot>` と `</slot>` で囲んで、中に何かを書くことはできません。
- 中身では、中身を書いたファイルの値と `<class>` などを使います。コンポーネントに渡した属性や、コンポーネントの `<class>` は使えません。
- 中身は、`<slot />` の所に書けるタグにします。`<table>` の中の `<slot />` なら、`<tr>` です。
- 2つ書くと、中身は2か所に出ます。中身がなければ、何も出ません。`<slot />` がなければ、中身は使いません。

## 例

受け取った中身を、中で使うコンポーネントに渡します。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <import name="list-rows" src="list-rows.xml" />
  </head>
  <sheet name="sheet1">
    <table address="A1">
      <list-rows><slot /></list-rows>
    </table>
  </sheet>
</component>
```

```xml
<!-- components/list-rows.xml -->
<component>
  <tr><th>header1</th></tr>
  <slot />
</component>
```

```xml
<!-- 使う側 -->
<book>
  <head>
    <import name="list-sheet" src="components/list-sheet.xml" />
  </head>
  <list-sheet>
    <tr><td>cell1</td></tr>
  </list-sheet>
</book>
```
