# 空の行を足して、行数をそろえる

配列の件数が変わっても、表をいつも同じ行数にします。配列の行を書いた後に、足りない分だけ空の行をくり返します。

```xml
<!-- book.xml -->
<book>
  {{const items = [
    {name: 'item1', value: 10},
    {name: 'item2', value: 20}
  ]}}
  <sheet name="sheet1">
    <!-- 見出しの下は、いつも5行 -->
    <table address="A1" class="border">
      <tr><th>name</th><th>value</th></tr>
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td>{{ item.value }}</td></tr>
      {{/each}}
      <!-- 5 - 2 で、空の行が3行 -->
      {{#each 5 - items.length as n}}
      <tr><td/><td/></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- 空の行にも、ほかの行と同じ数の `<td/>` を書きます。`<table>` の `class` は、空のセルにも付きます。
- 空の行に続きの番号を付けるときは、`{{ items.length + n }}` と書きます。

詳しくは、[`{{#each}}`](/template/each)を参照してください。

## 注意事項 {#notes}

配列の件数が決めた行数より多いと、表はその分だけ長くなります。下に置いた表やセルの番地を決めておくと、重なります。

```xml
<!-- book.xml -->
<book>
  {{const items = ['item1', 'item2', 'item3', 'item4']}}
  <sheet name="sheet1">
    <!-- 3行にそろえるつもりが、4行になる -->
    <table address="A1">
      {{#each items as item}}
      <tr><td>{{ item }}</td></tr>
      {{/each}}
      {{#each 3 - items.length as n}}
      <tr><td/></tr>
      {{/each}}
    </table>
    <!-- 4行目の item4 と重なる -->
    <cell address="A4">cell1</cell>
  </sheet>
</book>
```

`address="A+1"` のように書くと、上の表が長くなっても、その下に置けます。[`address`](/attributes/address)を参照してください。
