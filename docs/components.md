# コンポーネント（import）

同じ形のシートや行を別のファイルに分け、タグとして何度も使えます。

```xml
<!-- components/price-sheet.xml -->
<component>
  <head>
    <param name="title" />
    <param name="items" type="list" />
  </head>
  <sheet name="{{ title }}">
    <table address="A1">
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td>{{ item.price }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
  </head>
  <price-sheet title="売上" items="{{ sales }}" />
  <price-sheet title="経費" items="{{ costs }}" />
</book>
```

- `<import>` の `name` には、`-` を入れます。`<table>` のような、もとからあるタグと見分けるためです。
- `<import>` は、`<book>` と `<component>` の `<head>` に書けます。コンポーネントの中で、別のコンポーネントも使えます。

## 値を渡す {#attributes}

タグの属性に書いた値を、コンポーネントの中で `{{ 属性の名前 }}` と書いて使います。中で使えるのは、渡した値だけです。

| 渡すもの | 書き方 |
|---|---|
| 文字 | `title="売上"` |
| YAML の値 | `title="{{ company }}"` |
| 文字と混ぜる | `text="{{ company }} 御中"` |
| 式 | `address="A{{ items.length + 5 }}"` |
| リスト、まとまり | `items="{{ items }}"` |
| リストを直接書く | `tags="未着手, 対応中, 完了"` |

- リストを直接書けるのは、`<param>` が `type="list"` のときだけです。項目の前後のスペースは取り除きます。`tags=""` は空のリストです。空の項目（`a, , b` や最後のカンマ）があると中止します。
- リストやまとまりを渡すときは、`{{ 名前 }}` だけを書きます。前後に文字は付けられません。
- 式の中の文字は、`'…'` で囲みます。`"` は、属性の終わりになるためです。
- `{{#if}}`、`{{#each}}`、`{{const}}` は、属性には書けません。

## 受け取る値を決める（param） {#param}

```xml
<param name="title" />
<param name="note" value="" />
<param name="items" type="list" />
```

書いておくと、渡し忘れや打ち間違いがログに残ります。`value` があれば、渡さなくてもかまいません。`type` と `value` は、[値の宣言](/template/param)と同じです。

`<param>` を書かなくても、値は渡せます。

## 中身を渡す（slot） {#slot}

タグの中に書いたものが、`<slot />` の所に入ります。

```xml
<!-- components/company-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <cell address="A1">株式会社A　{{ title }}</cell>
    <slot />
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<company-sheet title="作業報告">
  <table address="A+2">…</table>
</company-sheet>
```

- 中身では、中身を書いたファイルの値と `<class>` などを使います。コンポーネントに渡した属性や、コンポーネントの `<class>` は使えません。
- `<slot />` は、`<table>` の中にも書けます。中身には `<tr>` を書きます。
- 2つ書くと、中身は2か所に出ます。中身がなければ何も出ません。`<slot />` がなければ、中身は使いません。
- 受け取った中身を、中で使うコンポーネントに渡すときは、`<task-rows><slot /></task-rows>` と書きます。

## 中だけで使う名前 {#scope}

コンポーネントの `<head>` に書いた[`<class>`、`<var>`](/xml/class#alias)、[`<rule>`](/xml/rule)、[`<condition>`](/xml/condition) は、そのコンポーネントの中だけで使えます。

- `<book>` に同じ名前があれば、コンポーネントのほうを使います。
- 中で使った、別のコンポーネントには届きません。
- 「XMLを作る」で保存した XML では、`<rule>` と `<condition>` は `<book>` の `<head>` に移り、`status@1` のような名前になります。

## 使う人が変えられる変数（default） {#var-default}

`<var>` に、`value` の代わりに `default` を書きます。

```xml
<!-- コンポーネント -->
<var name="--accent" default="#E2EEDA" />

<!-- 使う側の <book> の <head> -->
<var name="--accent" value="#DDEBF7" />
```

| コンポーネントの書き方 | `<book>` に同じ名前があるとき | ないとき |
|---|---|---|
| `value="…"` | コンポーネントの値 | コンポーネントの値 |
| `default="…"` | `<book>` の値 | `default` の値 |

- 両方書いたときは、`value` を使います。
- `<book>` の `<var>` には、`value` を書きます。

## パスの基準 {#paths}

パスは、それを書いたファイルのフォルダーから見て書きます。

| 書く場所 | 基準 |
|---|---|
| `<import src>` | `<import>` を書いたファイル |
| `<img src>` | `<img>` を書いたファイル |
| YAML の `template` | YAML のファイル |
| `<param type="path">` の値 | 値を書いたファイル |

画像のパスを渡すときは、受け取る `<param>` に `type="path"` を書きます。

```xml
<param name="logo" type="path" />
```

`type="path"` がないと、一番上のテンプレートのフォルダーから探します。
