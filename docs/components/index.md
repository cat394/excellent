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
    <import src="components/price-sheet.xml" />
  </head>
  <price-sheet title="売上" items="{{ sales }}" />
  <price-sheet title="経費" items="{{ costs }}" />
</book>
```

- ファイルの名前が、タグの名前になります。`price-sheet.xml` なら `<price-sheet>` です。
- 名前には、`-` を入れます。`<table>` のような、もとからあるタグと見分けるためです。
- 同じ名前のファイルを2つ使うときは、`<import name="other-sheet" src="other/price-sheet.xml" />` のように、`name` で片方の名前を変えます。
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
| リストを直接書く | `tags="{{ ['未着手', '対応中', '完了'] }}"` |

- 直接書くリストの書き方は、[`{{const}}` のリスト](/template/const#literal)と同じです。`{{ [] }}` は空のリストです。
- `{{ }}` を付けずに `tags="未着手, 完了"` と書くと、カンマの入ったただの文字になります。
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

## 中だけで使う名前 {#scope}

コンポーネントの `<head>` に書いた[`<class>`、`<var>`](/xml/alias)、[`<rule>`](/xml/rule)、[`<condition>`](/xml/condition) は、そのコンポーネントの中だけで使えます。

- `<book>` に同じ名前があれば、コンポーネントのほうを使います。
- 中で使った、別のコンポーネントには届きません。
- 「XMLを作る」で保存した XML では、`<rule>` と `<condition>` は `<book>` の `<head>` に移り、`status@1` のような名前になります。

## 関係するページ {#next}

| したいこと | ページ |
|---|---|
| タグの中に書いたものを、コンポーネントに入れる | [中身を渡す（slot）](/components/slot) |
| 使う人が、色などを変えられるようにする | [変えられる変数（var）](/components/var) |
| 画像や部品の場所を書く | [パスの基準](/components/paths) |
