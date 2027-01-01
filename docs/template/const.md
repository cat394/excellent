# const

const宣言は、[式](/template/expression)の結果に名前を付けて、使い回せるようにします。`{{const 名前 = 式}}` と書きます。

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
- [#eachブロック](/template/each)、[`? :`](/template/expression#logic)、[コンポーネントの属性](/tags/component#attributes)、[param宣言の省略したときの値](/template/param#default)にも、直接書けます。

## メモ

- [スコープ](/scope)は、書いた所から、それを囲むブロック（#if、#each）の終わりまでです。囲むブロックがなければ、ファイルの終わりまでです。`<sheet>` や `<table>` では区切られません。
- #eachブロックの中に書くと、くり返すたびに計算します。
- YAML の配列やオブジェクトにも、名前を付けられます（`{{const list = data1.items}}`）。
- コンポーネントの中には届きません。属性で渡します。
- `class` の中の色などに名前を付けるときは、[`<var>`](/tags/var) を参照してください。
- 名前に、`true`、`false`、`and`、`or` は使えません。
- 値は変えられません。同じスコープに同じ名前をもう一度書くと、ブックを作らずに中止します。
