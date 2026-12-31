# 属性で値を渡す

使う側のタグに書いた属性を、コンポーネントの中で `{{ 属性の名前 }}` として使えます。

```xml
<!-- components/list-row.xml -->
<component>
  <tr>
    <td>{{ name }}</td>
    <td type="number">{{ value }}</td>
  </tr>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-row.xml"/>
  </head>
  <sheet name="sheet1">
    {{const unit = 'kg'}}
    <table address="A1">
      <!-- 文字 -->
      <list-row name="item1" value="10"/>
      <!-- 値と文字を混ぜる。item2（kg）になる -->
      <list-row name="item2（{{ unit }}）" value="20"/>
      <!-- 式。30 になる -->
      <list-row name="item3" value="{{ 10 + 20 }}"/>
    </table>
  </sheet>
</book>
```

- 属性の名前は、自由に決められます。

詳しくは、[`<component>` の属性](/tags/component#attributes)を参照してください。

## 注意事項 {#notes}

使う側の YAML の値や `{{const}}` は、コンポーネントに届きません。渡していない値を使うと、空になります。

```xml
<!-- components/unit-row.xml -->
<component>
  <tr>
    <td>{{ name }}</td>
    <td>{{ unit }}</td>
  </tr>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/unit-row.xml"/>
  </head>
  {{const unit = 'kg'}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- unit を渡していないので、2列目は空になる -->
      <unit-row name="item1"/>
      <!-- 渡したので、2列目に kg が入る -->
      <unit-row name="item2" unit="{{ unit }}"/>
    </table>
  </sheet>
</book>
```

「ログ」シートには、次のように残ります。

```text
「unit」の値がないため、空にしました。
```
