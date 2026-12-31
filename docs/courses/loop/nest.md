# くり返しの中でくり返す

オブジェクトの中に配列があるときは、`{{#each}}` の中に、もう1つ `{{#each}}` を書きます。

```xml
<!-- book.xml -->
<book>
  {{const items = [
    {name: 'item1', values: [10, 20]},
    {name: 'item2', values: [30, 40]}
  ]}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- 1行目は item1、10、20。2行目は item2、30、40 -->
      {{#each items as item}}
      <tr>
        <td>{{ item.name }}</td>
        {{#each item.values as value}}
        <td>{{ value }}</td>
        {{/each}}
      </tr>
      {{/each}}
    </table>
  </sheet>
  <!-- シートもくり返せる。シートは item1 と item2 の2枚 -->
  {{#each items as item}}
  <sheet name="{{ item.name }}">
    <table address="A1">
      {{#each item.values as value}}
      <tr><td>{{ value }}</td></tr>
      {{/each}}
    </table>
  </sheet>
  {{/each}}
</book>
```

- 内側では、外側の名前（`item`）も使えます。
- 番号も使うときは、`item, i` と `value, j` のように、番号にも別の名前を付けます。

詳しくは、[`{{#each}}`](/template/each)を参照してください。

## 注意事項 {#notes}

内側に、外側と同じ名前は付けられません。エラーで止まります。

```xml
<!-- book.xml -->
<book>
  {{const items = [{name: 'item1', values: [10, 20]}]}}
  <sheet name="sheet1">
    <table address="A1">
      {{#each items as item}}
      <tr>
        <!-- 外側と同じ item を付けている -->
        {{#each item.values as item}}
        <td>{{ item }}</td>
        {{/each}}
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```text
{{#each item.values as item}}の名前が、外側の名前と重なっています。
```
