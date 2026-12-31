# 1行おきに色を付ける

番号を2で割った余りは、0、1、0、1 と続きます。余りが1の行だけに、背景の色を付けます。

```xml
<!-- book.xml -->
<book>
  {{const items = ['item1', 'item2', 'item3', 'item4']}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- item2 と item4 の行に、色が付く -->
      {{#each items as item, i}}
      <tr class="{{ i % 2 == 1 ? 'bg-[#F2F2F2]' : '' }}">
        <td>{{ i + 1 }}</td><td>{{ item }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- `条件 ? 値 : 値` は、条件が成り立てば前の値、成り立たなければ後ろの値になります。
- ほかの `class` と一緒に書くときは、`class="h-24 {{ i % 2 == 1 ? 'bg-[#F2F2F2]' : '' }}"` のように、スペースで区切ります。

詳しくは、[式](/template/expression)を参照してください。

## 注意事項 {#notes}

`== 1` を省くと、全部の行に色が付きます。`0` も `true` として扱うためです。ログには残りません。

```xml
<!-- book.xml -->
<book>
  {{const items = ['item1', 'item2', 'item3', 'item4']}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- == 1 がないので、4行とも色が付く -->
      {{#each items as item, i}}
      <tr class="{{ i % 2 ? 'bg-[#F2F2F2]' : '' }}">
        <td>{{ item }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`false` として扱う値は、[`{{#if}}`](/template/if#falsy)を参照してください。
