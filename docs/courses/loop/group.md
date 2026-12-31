# 同じ種類ごとにまとめる

`group(配列, 'キー')` は、キーの値が同じものを1つのグループにまとめます。グループをくり返し、その中で項目をくり返します。

```xml
<!-- book.xml -->
<book>
  {{const items = [
    {name: 'item1', type: 'type1'},
    {name: 'item2', type: 'type2'},
    {name: 'item3', type: 'type1'}
  ]}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- type1（2件）、item1、item3、type2（1件）、item2 の5行 -->
      {{#each group(items, 'type') as g}}
      <tr><th>{{ g.key }}（{{ g.items.length }}件）</th></tr>
      {{#each g.items as item}}
      <tr><td>{{ item.name }}</td></tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```

- `g.key` はまとめた値、`g.items` はそのグループの項目の配列です。
- グループも項目も、配列に出てきた順に並びます。先に並べ替えておく必要はありません。

詳しくは、[`group`](/functions/group)を参照してください。

## 注意事項 {#notes}

キーは、`'…'` で囲みます。囲まないと、何も書かずに、ログに残ります。

```xml
<!-- book.xml -->
<book>
  {{const items = [{name: 'item1', type: 'type1'}]}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- type を '…' で囲んでいないので、この行は書かれない -->
      {{#each group(items, type) as g}}
      <tr><th>{{ g.key }}</th></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```text
式「group(items, type)」: group(配列, 'キー') の形で書いてください。
```

キーの打ち間違いは、ログに残りません。全部の項目が、`g.key` が空の1つのグループになります。

```xml
<!-- book.xml -->
<book>
  {{const items = [
    {name: 'item1', type: 'type1'},
    {name: 'item2', type: 'type2'}
  ]}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- type を typ と書いたので、「（2件）」の1行だけになる -->
      {{#each group(items, 'typ') as g}}
      <tr><th>{{ g.key }}（{{ g.items.length }}件）</th></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
