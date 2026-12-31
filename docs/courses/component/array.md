# 配列やオブジェクトを渡す

属性に `{{ }}` だけを書くと、配列やオブジェクトをそのまま渡せます。

```xml
<!-- components/list-table.xml -->
<component>
  <table address="A1">
    {{#each items as item}}
    <tr>
      <td>{{ item.name }}</td>
      <td type="number">{{ item.value }}</td>
      <td>{{ unit.name }}</td>
    </tr>
    {{/each}}
  </table>
</component>
```

```xml
<!-- book.xml。2行の表ができる -->
<book>
  <head>
    <import src="components/list-table.xml"/>
  </head>
  <sheet name="sheet1">
    {{const items = [
      {name: 'item1', value: 10},
      {name: 'item2', value: 20}
    ]}}
    {{const unit = {name: 'kg'}}}
    <list-table items="{{ items }}" unit="{{ unit }}"/>
  </sheet>
</book>
```

- `{{ }}` の前後に文字を書くと、配列やオブジェクトとして渡せません。
- 配列は、`items="{{ ['item1', 'item2'] }}"` のように、属性に直接書けます。

詳しくは、[`<component>` の属性](/tags/component#attributes)を参照してください。
