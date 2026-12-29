# 名前を付ける（const）

`{{const 名前 = 式}}` で、[式](/template/expression)の結果に名前を付けて、使い回します。

```xml
{{#each items as item}}
{{const amount = item.price * item.qty}}
<tr><td>{{ amount }}</td><td>{{ amount * 0.1 }}</td></tr>
{{/each}}
```

- 使えるのは、それを囲む `{{#each}}` か `{{#if}}` の終わりまでです。囲むものがなければ、ファイルの終わりまでです。`<sheet>` や `<table>` では区切られません。
- YAML のリストやまとまりにも、名前を付けられます（`{{const list = shop.items}}`）。
- 値は変えられません。同じ名前をもう一度書くと中止します。
- コンポーネントの中には届きません。属性で渡します。
- `class` の中の色などには、[`<var>`](/xml/alias) を使います。

## リストとまとまり {#literal}

変わらない短いリストは、XML に直接書けます。

```xml
{{const menu = [
  {name: 'カフェラテ', price: 450},
  {name: 'ホットココア', price: 480}
]}}
```

- 文字と日付は、`'` か `"` で囲みます。数、`true`、`false` はそのまま書きます。
- ほかの名前や計算は書けません。
- `[ ]` は、[コンポーネントの属性](/components/#attributes)と、[`<param>` の `value`](/template/param#optional) にも書けます。`{ }` から始められるのは、`{{const}}` だけです。

> [!NOTE] メモ
> まとまりの途中で `}` が2つ続くときは、`} }` と間を空けます。`}}` は、`{{const}}` の終わりの印だからです。
