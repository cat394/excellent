# 列をくり返す

`<tr>` の中に `{{#each}}` を書くと、セルが横に並びます。

```xml
<!-- book.xml -->
<book>
  {{const names = ['name1', 'name2', 'name3']}}
  <sheet name="sheet1">
    <table address="A1" class="border">
      <!-- 題名は、列の数だけ横につなげる -->
      <tr><th colspan="{{ names.length }}">title1</th></tr>
      <!-- name1、name2、name3 が横に並ぶ -->
      <tr>
        {{#each names as name}}
        <th>{{ name }}</th>
        {{/each}}
      </tr>
      <!-- 下の行も、同じ数だけセルを書く -->
      <tr>
        {{#each names as name, i}}
        <td>cell{{ i + 1 }}</td>
        {{/each}}
      </tr>
    </table>
  </sheet>
</book>
```

- 列の数が決まっているときは、`{{#each 3 as n}}` と書けます。
- 行も列もくり返すときは、[くり返しの中でくり返す](/courses/loop/nest)を参照してください。

詳しくは、[`{{#each}}`](/template/each)を参照してください。

## 注意事項 {#notes}

`<tr>` を `{{#each}}` の中に入れると、横ではなく縦に並びます。

```xml
<!-- book.xml -->
<book>
  {{const names = ['name1', 'name2', 'name3']}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- 行が3つできるので、縦に並ぶ -->
      {{#each names as name}}
      <tr><th>{{ name }}</th></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
