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
  </head>
  <sheet name="{{ title }}">
    <cell address="A1">{{ unit }}</cell>
    {{#if note}}
    <cell address="B1">{{ note }}</cell>
    {{/if}}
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
  <list-sheet title="sheet1"/>
  <!-- A1 は cm、B1 は note1。表は item3 の1行 -->
  <list-sheet title="sheet2" unit="cm" note="note1" items="{{ ['item3'] }}"/>
</book>
```

- `value=""` は、空になります。`{{#if}}` では `false` として扱います。

詳しくは、[`<param>` の `value`](/tags/param#value)を参照してください。

## 注意事項 {#notes}

`value` のない `<param>` は、省略できません。省略すると、空になります。

```xml
<!-- components/memo-sheet.xml -->
<component>
  <head>
    <param name="title"/>
    <!-- value がない -->
    <param name="memo"/>
  </head>
  <sheet name="{{ title }}">
    <cell address="A1">{{ memo }}</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/memo-sheet.xml"/>
  </head>
  <!-- memo を省略したので、A1 は空になる -->
  <memo-sheet title="sheet1"/>
</book>
```

「ログ」シートには、次のように残ります。

```text
<memo-sheet>の「memo」が渡されていません。
「memo」の値がないため、空にしました。
```

省略してもよい値なら、`<param name="memo" value=""/>` と書きます。
