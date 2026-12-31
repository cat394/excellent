# コンポーネント内だけの \<rule> と \<condition> を作る

`<rule>` と `<condition>` も、コンポーネントの `<head>` に書けます。中では、渡した値を `{{ }}` で使えます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <param name="title"/>
    <param name="options" type="array"/>
    <param name="done"/>
    <rule name="choice" type="list">
      {{#each options as option}}
      <option>{{ option }}</option>
      {{/each}}
    </rule>
    <condition name="choice">
      <highlight match="{{ done }}" class="bg-[#E2EEDA]"/>
    </condition>
  </head>
  <sheet name="{{ title }}">
    <cell address="A1" rule="choice" condition="choice"></cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  <!-- A1 で item1 と item2 を選べる。item2 を選ぶと、色が付く -->
  <list-sheet title="sheet1" options="{{ ['item1', 'item2'] }}" done="item2"/>
  <!-- A1 で item3 と item4 を選べる。item4 を選ぶと、色が付く -->
  <list-sheet title="sheet2" options="{{ ['item3', 'item4'] }}" done="item4"/>
</book>
```

- 名前は、そのファイルの中だけで使えます。2回使っても、`<book>` に同じ名前があっても、混ざりません。

詳しくは、[`<rule>`](/tags/rule)と[`<condition>`](/tags/condition)を参照してください。

## 注意事項 {#notes}

コンポーネントの `<rule>` と `<condition>` を、`book.xml` で使うことはできません。何も付かず、ログに残ります。

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  <sheet name="sheet1">
    <!-- choice は、list-sheet.xml の中だけの名前 -->
    <cell address="A1" rule="choice" condition="choice"></cell>
  </sheet>
</book>
```

```text
ルール「choice」は<rule>で定義されていません。
条件付き書式「choice」は<condition>で定義されていません。
```
