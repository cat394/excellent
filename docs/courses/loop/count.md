# 決まった回数くり返す

`{{#each}}` に配列ではなく整数を書くと、その回数だけくり返します。`as` の後ろの名前には、1から順に数が入ります。

```xml
<!-- book.xml -->
<book>
  {{const count = 2}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- 1、2、3 の3行 -->
      {{#each 3 as n}}
      <tr><td>{{ n }}</td></tr>
      {{/each}}
    </table>
    <table address="C1">
      <!-- count は2なので、2行 -->
      {{#each count as n}}
      <tr><td>cell{{ n }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- 回数は、数、名前、式のどれでも書けます。YAML の値も使えます。
- 0以下のときは、何も書きません。

詳しくは、[`{{#each}}`](/template/each)を参照してください。

## 注意事項 {#notes}

`2.5` や `3回` のように、整数でない値ではくり返せません。何も書かずに、ログに残ります。

```xml
<!-- book.xml -->
<book>
  <!-- 数だけを書いていない -->
  {{const count = '3回'}}
  <sheet name="sheet1">
    <table address="A1">
      <tr><td>cell1</td></tr>
      <!-- この行は書かれない -->
      {{#each count as n}}
      <tr><td>{{ n }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```text
「count」は配列でも整数でもないため、{{#each}}の中は出力しません。
```

「回」を付けて見せるときは、`{{ n }}回` のように、`{{ }}` の外に書きます。
