# \<component>

コンポーネントです。同じ形のシートや行を別のファイルに分け、タグとして何度も使えます。そのファイルのいちばん外側に書きます。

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

| 中に書くタグ | 書くもの |
|---|---|
| [`<head>`](/tags/head) | そのコンポーネントの中だけで使う設定 |
| `<sheet>`、`<table>`、`<tr>` など | 使う所に入るもの |
| [`<slot />`](/tags/slot) | 使う側がタグの中に書いたものが入る所 |

使う側では、[`<import>`](/tags/import) で名前を付けてから使います。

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

- 渡し忘れをログに残すときは、[`<param>`](/tags/param) を書きます。
- 直接書くリストの書き方は、[const のリスト](/template/const#literal)と同じです。`{{ [] }}` は空のリストです。
- `{{ }}` を付けずに `tags="未着手, 完了"` と書くと、カンマの入ったただの文字になります。
- リストやまとまりを渡すときは、`{{ 名前 }}` だけを書きます。前後に文字は付けられません。
- 式の中の文字は、`'…'` で囲みます。`"` は、属性の終わりになるためです。
- `{{#if}}`、`{{#each}}`、`{{const}}` は、属性には書けません。
