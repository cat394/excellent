# \<var> の値を外部から受け取れるようにする

コンポーネントの `<var>` の `value` に、外部の `<var>` の名前と、それがないときの値を、カンマで並べて書きます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <var name="--accent" value="--list-accent, #E2EEDA"/>
  </head>
  <sheet name="{{ title }}">
    <cell address="A1" class="bg-[--accent]">cell1</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml。背景は #FBEBD3 になる -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
    <!-- この行がなければ、背景は #E2EEDA になる -->
    <var name="--list-accent" value="#FBEBD3"/>
  </head>
  <list-sheet title="sheet1"/>
</book>
```

- 左から順に見て、最初に使えるものを使います。
- コンポーネントが重なっているときは、すぐ外側のコンポーネントから順に探し、最後に `<book>` を見ます。

詳しくは、[`<var>`](/tags/var#component)を参照してください。
