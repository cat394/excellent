# 属性をオプションにする

param宣言に `=` で値を書くと、その属性を省略できます。省略したときは、その値を使います。

```xml
<!-- components/list-sheet.xml -->
<component>
  {{param title: string}}
  {{param unit: string = 'kg'}}
  {{param note?: string}}
  {{param items: string[] = ['item1', 'item2']}}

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
  {{import 'components/list-sheet.xml'}}

  <!-- A1 は kg。B1 は書かない。表は item1 と item2 の2行 -->
  <list-sheet title="sheet1"/>
  <!-- A1 は cm、B1 は note1。表は item3 の1行 -->
  <list-sheet title="sheet2" unit="cm" note="note1" items="{{ ['item3'] }}"/>
</book>
```

- `note?` のように、名前に `?` を付けると、省略したときに空になります。#ifブロックでは `false` として扱います。

詳しくは、[param宣言の省略したときの値](/template/param#default)を参照してください。

## 注意事項 {#notes}

`=` も `?` もない param宣言は、省略できません。省略すると、空になります。

```xml
<!-- components/memo-sheet.xml -->
<component>
  {{param title: string}}
  <!-- = も ? もない -->
  {{param memo: string}}

  <sheet name="{{ title }}">
    <cell address="A1">{{ memo }}</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  {{import 'components/memo-sheet.xml'}}

  <!-- memo を省略したので、A1 は空になる -->
  <memo-sheet title="sheet1"/>
</book>
```

「ログ」シートには、次のように残ります。

```text
<memo-sheet>の「memo」が渡されていません。
「memo」の値がないため、空にしました。
```

省略してもよい値なら、`{{param memo?: string}}` と書きます。
