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
    <import src="components/slot-sheet.xml" />
  </head>
  <slot-sheet>
    <cell address="A2">cell2</cell>
  </slot-sheet>
</book>
```

## 属性

ありません。

## メモ

- 中身の[スコープ](/scope)は、中身を書いたファイルです。コンポーネントに渡した属性や、コンポーネントの `<class>` は使えません。
- 中身は、`<slot />` の所に書けるタグにします。`<table>` の中の `<slot />` なら、`<tr>` です。
- 2つ書くと、中身は2か所に出ます。中身がなければ、何も出ません。`<slot />` がなければ、中身は使いません。
- 受け取った中身は、`<list-rows><slot /></list-rows>` のように書いて、別のコンポーネントに渡せます。
- いつも `<slot />` と書きます。`<slot>` と `</slot>` で囲むと、ブックを作らずに中止します。

## 例

```xml
<!-- components/list-sheet.xml -->
<component>
  <sheet name="sheet1">
    <table address="A1">
      <tr><th>header1</th></tr>
      <slot />
    </table>
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<book>
  <head>
    <import src="components/list-sheet.xml" />
  </head>
  <list-sheet>
    <tr><td>cell1</td></tr>
    <tr><td>cell2</td></tr>
  </list-sheet>
</book>
```
