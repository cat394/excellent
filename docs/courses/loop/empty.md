# 配列が空のときに、別の行を書く

`{{#if items}}` は、配列に1件以上あるときに成り立ちます。空のときに書く行は、`{{:else}}` の後ろに書きます。

```xml
<!-- book.xml -->
<book>
  {{const items = []}}
  <sheet name="sheet1">
    <table address="A1">
      <tr><th>name</th></tr>
      {{#if items}}
      {{#each items as item}}
      <tr><td>{{ item }}</td></tr>
      {{/each}}
      {{:else}}
      <!-- items が空なので、この行を書く -->
      <tr><td>ありません</td></tr>
      {{/if}}
    </table>
  </sheet>
</book>
```

- YAML に `items` がないときも、`{{:else}}` の後ろを書きます。

詳しくは、[`{{#if}}`](/template/if)を参照してください。

## 注意事項 {#notes}

`{{:else}}` を `{{#each}}` の中に書くことはできません。エラーで止まります。

```xml
<!-- book.xml -->
<book>
  {{const items = []}}
  <sheet name="sheet1">
    <table address="A1">
      {{#each items as item}}
      <tr><td>{{ item }}</td></tr>
      <!-- each の中に書いている -->
      {{:else}}
      <tr><td>ありません</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```text
{{#each items as item}}の中に{{:else}}や{{:else if …}}は書けません。
```

`{{#if items.length}}` とも書けません。件数が0でも `true` として扱うので、`{{:else}}` の後ろは書かれず、ログにも残りません。

```xml
<!-- book.xml -->
<book>
  {{const items = []}}
  <sheet name="sheet1">
    <table address="A1">
      <tr><th>name</th></tr>
      <!-- 0件でも成り立つので、「ありません」は書かれない -->
      {{#if items.length}}
      {{#each items as item}}
      <tr><td>{{ item }}</td></tr>
      {{/each}}
      {{:else}}
      <tr><td>ありません</td></tr>
      {{/if}}
    </table>
  </sheet>
</book>
```
