# 番号を付ける

`as item, i` と書くと、`i` に番号が入ります。番号は0から始まるので、1から見せるときは `i + 1` と書きます。

```xml
<!-- book.xml -->
<book>
  {{const items = ['item1', 'item2', 'item3']}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- 1 item1、2 item2、3 item3 -->
      {{#each items as item, i}}
      <tr><td>{{ i + 1 }}</td><td>{{ item }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- 番号の名前は、`i` でなくてもかまいません。
- 最後の1件だけを変えるときは、`{{#if i == items.length - 1}}` と書きます。

詳しくは、[`{{#each}}`](/template/each)を参照してください。

## 注意事項 {#notes}

番号は、ブックを作るときに決まります。あとから Excel で行を削除しても、残りの番号は変わりません。

削除したときに番号も変えるには、Excel の式を書きます。

```xml
<!-- book.xml -->
<book>
  {{const items = ['item1', 'item2', 'item3']}}
  <sheet name="sheet1">
    <table address="A1">
      <tr><th>番号</th><th>name</th></tr>
      <!-- 見出しが1行目にあるので、行の番号から1を引く -->
      {{#each items as item}}
      <tr><td type="formula">=ROW()-1</td><td>{{ item }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
