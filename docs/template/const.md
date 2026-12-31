# const

`{{const 名前 = 式}}` で、[式](/template/expression)の結果に名前を付けて、使い回します。

```xml
<sheet name="sheet1">
  {{const amount = 100 * 3}}
  <cell address="A1">{{ amount }}</cell>
  <cell address="A2">{{ amount * 2 }}</cell>
</sheet>
```

## 配列とオブジェクト {#literal}

変わらない短い配列は、XML に直接書けます。

```xml
{{const items = [
  {name: 'item1', value: 10},
  {name: 'item2', value: 20}
]}}
```

- 文字と日付は、`'` か `"` で囲みます。数、`true`、`false` はそのまま書きます。
- 名前や計算も書けます（`{name: item.name, total: item.value * 2}`）。
- 囲み忘れた文字は、名前として読みます。その名前の値がなければ、そこだけを空にしてログに残します。
- [`{{#each}}`](/template/each) と [`? :`](/template/expression#logic) にも、直接書けます。
- `[ ]` は、[コンポーネントの属性](/tags/component#attributes)と、[`<param>` の `value`](/tags/param#value) にも書けます。`{ }` からは始められません。`value` の中では、名前は使えません。
- オブジェクトの途中で `}` が2つ続くときは、`} }` と間を空けます。`}}` は、`{{const}}` や `{{#each}}` の終わりの印だからです。

## メモ

- [スコープ](/scope)は、書いた所から、それを囲む `{{#each}}` か `{{#if}}` の終わりまでです。囲むものがなければ、ファイルの終わりまでです。`<sheet>` や `<table>` では区切られません。
- `{{#each}}` の中に書くと、くり返すたびに計算します。
- YAML の配列やオブジェクトにも、名前を付けられます（`{{const list = data1.items}}`）。
- コンポーネントの中には届きません。属性で渡します。
- `class` の中の色などに名前を付けるときは、[`<var>`](/tags/var) を参照してください。
- 値は変えられません。同じスコープに同じ名前をもう一度書くと、ブックを作らずに中止します。
