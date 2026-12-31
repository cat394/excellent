# 属性をオプションにする

`<param>` に `value` を書くと、その属性を省略できます。省略したときは、`value` の値を使います。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <param name="title"/>
    <param name="unit" value="kg"/>
    <param name="note" value=""/>
    <param name="items" type="array" value="['item1', 'item2']"/>
    <!-- value がないので、省略できない -->
    <param name="memo"/>
  </head>
  <sheet name="{{ title }}">
    <cell address="A1">{{ unit }}</cell>
    {{#if note}}
    <cell address="B1">{{ note }}</cell>
    {{/if}}
    <cell address="C1">{{ memo }}</cell>
    <table address="A3">
      {{#each items as item}}
      <tr><td>{{ item }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  <!-- A1 は kg。B1 は書かない。表は item1 と item2 の2行 -->
  <list-sheet title="sheet1" memo="memo1"/>
  <!-- A1 は cm、B1 は note1。表は item3 の1行 -->
  <list-sheet title="sheet2" memo="memo1"
    unit="cm" note="note1" items="{{ ['item3'] }}"/>
  <!-- 失敗する例。memo を省略したので、C1 は空になり、ログに残る -->
  <list-sheet title="sheet3"/>
</book>
```

- `value=""` は、空になります。`{{#if}}` では「ない」とみなします。
- `value` のない `<param>` を省略すると、「ログ」シートに次のように残ります。

```text
<list-sheet>の「memo」が渡されていません。
「memo」の値がないため、空にしました。
```

詳しくは、[`<param>` の `value`](/tags/param#value)を参照してください。
