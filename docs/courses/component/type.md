# 属性の型付け

受け取る属性の名前と型を param宣言に書くと、渡し忘れや書き間違いがログに残ります。

```xml
<!-- components/list-sheet.xml -->
<component>
  {{param title: string}}
  {{param count: number}}
  {{param items: {name: string, value: number}[]}}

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
  {{import 'components/list-sheet.xml'}}

  {{const items = [{name: 'item1', value: 10}]}}
  <list-sheet title="title1" count="1" items="{{ items }}"/>
</book>
```

| 種類 | 受け取る値 |
|---|---|
| `string` | 文字 |
| `number` | 数値 |
| `date` | 日付 |
| `boolean` | `true` か `false` |
| `path` | [ファイルの場所](/courses/component/path) |
| `{name: string, value: number}` | 決まったキーを持つオブジェクト |
| `string[]`、`{name: string}[]` | 配列。種類の後ろに `[]` を付ける |
| `array`、`object` | 配列、オブジェクト。中身は調べない |
| 書かない（`{{param title}}`） | どんな値でもよい |

- param宣言を1つも書かなければ、何も調べません。

詳しくは、[param宣言](/template/param)を参照してください。

## 注意事項 {#notes}

param宣言と合わない値があっても、ログに残すだけで、ブックは作ります。

```xml
<!-- book.xml -->
<book>
  {{import 'components/list-sheet.xml'}}

  {{const items = [{name: 'item1', value: 10}]}}
  <!-- title がなく、count が数ではない -->
  <list-sheet count="abc" items="{{ items }}"/>
</book>
```

param宣言と合わない所が、「ログ」シートに次のように残ります。

```text
<list-sheet>の「title」が渡されていません。
<list-sheet>の「count」は数値で書いてください: abc
```
