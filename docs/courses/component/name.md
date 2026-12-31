# 1枚のシートで同じコンポーネントを2回使う

置く場所の `address` と、セルに付ける `name` を属性で渡すと、1枚のシートで何度でも使えます。

```xml
<!-- components/value-cell.xml -->
<component>
  <head>
    <param name="address"/>
    <param name="cell_name"/>
    <param name="value" type="number"/>
  </head>
  <cell address="{{ address }}" type="number" name="{{ cell_name }}">{{ value }}</cell>
</component>
```

```xml
<!-- book.xml。A3 は 30 になる -->
<book>
  <head>
    <import src="components/value-cell.xml"/>
  </head>
  <sheet name="sheet1">
    <value-cell address="A1" cell_name="first_value" value="10"/>
    <value-cell address="A2" cell_name="second_value" value="20"/>
    <cell address="A3" type="formula">=first_value+second_value</cell>
  </sheet>
</book>
```

- 別のシートで使うときは、同じ名前でもかまいません。名前のスコープは、シートだからです。

詳しくは、[`name`](/attributes/name)と[`address`](/attributes/address)を参照してください。

## 注意事項 {#notes}

1枚のシートで同じ `name` を2回渡すと、2回目は名前が付きません。値は入ります。

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/value-cell.xml"/>
  </head>
  <sheet name="sheet1">
    <value-cell address="A1" cell_name="first_value" value="10"/>
    <!-- 20 は入るが、名前は付かない -->
    <value-cell address="A2" cell_name="first_value" value="20"/>
  </sheet>
</book>
```

「ログ」シートには、次のように残ります。

```text
名前「first_value」は、このシートですでに付けています。
```

コンポーネントに `name="total"` と直接書いたときも、2回目は同じように名前が付きません。
