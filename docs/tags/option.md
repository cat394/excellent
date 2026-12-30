# \<option>

セルの ▼ から選べる値です。`type="list"` の [`<rule>`](/tags/rule) の中に、1つずつ書きます。

```xml
<book>
  <head>
    <rule name="rule1" type="list">
      <option>item1</option>
      <option>item2</option>
    </rule>
  </head>
  <sheet name="sheet1">
    <cell address="A1" rule="rule1">item1</cell>
  </sheet>
</book>
```

## 属性

ありません。

## 許可する内容

- 文字

## メモ

- 書いた順に並びます。
- [`{{#each}}`](/template/each) で、リストから作れます（`{{#each items as item}}<option>{{ item }}</option>{{/each}}`）。
- カンマは使えません。全部をカンマでつないで、255文字までです。Excel に、カンマでつないだ1つの文字で渡すためです。
- 空の `<option>` は書けません。
- どれかに誤りがあると、その `<rule>` を使わずに、ログに残します。

## 例

```xml
<book>
  <head>
    <rule name="rule1" type="list">
      <option>item1</option>
      <option>item2</option>
      <option>item3</option>
    </rule>
  </head>
  <sheet name="sheet1">
    <table address="A1">
      <tr><th>header1</th></tr>
      <tr><td rule="rule1">item2</td></tr>
      <!-- 空のセルでも、▼ から選べる -->
      <tr><td rule="rule1"></td></tr>
    </table>
  </sheet>
</book>
```
