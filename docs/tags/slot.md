# \<slot>

コンポーネントのタグの中に書いたものが、`<slot />` の所に入ります。`<component>` の中に書きます。

```xml
<!-- components/company-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <cell address="A1">株式会社A　{{ title }}</cell>
    <slot />
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<company-sheet title="作業報告">
  <table address="A+2">…</table>
</company-sheet>
```

- 中身では、中身を書いたファイルの値と `<class>` などを使います。コンポーネントに渡した属性や、コンポーネントの `<class>` は使えません。
- `<slot />` は、`<table>` の中にも書けます。中身には `<tr>` を書きます。
- 2つ書くと、中身は2か所に出ます。中身がなければ何も出ません。`<slot />` がなければ、中身は使いません。
- 受け取った中身を、中で使うコンポーネントに渡すときは、`<task-rows><slot /></task-rows>` と書きます。
