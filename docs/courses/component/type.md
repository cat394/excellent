# 属性の型付け

受け取る属性の名前と型を `<param>` に書くと、渡し忘れや書き間違いがログに残ります。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <param name="title"/>
    <param name="count" type="number"/>
    <param name="items" type="array">
      <param name="name"/>
      <param name="value" type="number"/>
    </param>
  </head>
  <sheet name="sheet1">
    <cell address="A1">{{ title }}</cell>
    <cell address="B1" type="number">{{ count }}</cell>
    <table address="A3">
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td type="number">{{ item.value }}</td></tr>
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
  {{const items = [{name: 'item1', value: 10}]}}
  <list-sheet title="title1" count="1" items="{{ items }}"/>
</book>
```

| `type` | 受け取る値 |
|---|---|
| `string`（省略したとき） | 文字 |
| `number` | 数値 |
| `date` | 日付 |
| `boolean` | `true` か `false` |
| `array` | 配列。中に `<param>` を書くと、中身も調べる |
| `object` | オブジェクト。中に `<param>` を書くと、中のキーも調べる |
| `path` | [ファイルの場所](/courses/component/path) |

- `<param>` を1つも書かなければ、何も調べません。

詳しくは、[`<param>`](/tags/param)を参照してください。

## 注意事項 {#notes}

`<param>` と合わない値があっても、ログに残すだけで、ブックは作ります。

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  {{const items = [{name: 'item1', value: 10}]}}
  <!-- title がなく、count が数ではない -->
  <list-sheet count="abc" items="{{ items }}"/>
</book>
```

`<param>` と合わない所が、「ログ」シートに次のように残ります。

```text
<list-sheet>の「title」が渡されていません。
<list-sheet>の「count」は数値で書いてください: abc
```
