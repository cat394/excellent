# \<component>

コンポーネントを表します。同じ形のシートや行を別のファイルに分け、タグとして何度も使うために書きます。そのファイルのいちばん外側に書きます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <param name="title" />
    <param name="items" type="list" />
  </head>
  <sheet name="{{ title }}">
    <table address="A1">
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td>{{ item.value }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<book>
  <head>
    <import name="list-sheet" src="components/list-sheet.xml" />
  </head>
  <list-sheet title="sheet1" items="{{ list1 }}" />
  <list-sheet title="sheet2" items="{{ list2 }}" />
</book>
```

## 属性 {#attributes}

`<component>` にはありません。使う側のタグに書いた属性が、コンポーネントの中で `{{ 属性の名前 }}` として使えます。

| 渡すもの | 書き方 |
|---|---|
| 文字 | `title="sheet1"` |
| YAML の値 | `title="{{ name1 }}"` |
| 文字と混ぜる | `title="{{ name1 }}-1"` |
| 式 | `address="A{{ items.length + 5 }}"` |
| リスト、まとまり | `items="{{ items }}"` |
| リストを直接書く | `items="{{ ['item1', 'item2'] }}"` |

## 中に書くタグ

| タグ | 内容 |
|---|---|
| [`<head>`](/tags/head) | そのコンポーネントの中だけで使う設定 |
| `<sheet>`、`<table>`、`<tr>` など | 使う所に入るもの。いくつ並べてもよい |
| [`<slot />`](/tags/slot) | 使う側がタグの中に書いたものが入る所 |

## メモ

- 中で使えるのは、属性で渡した値だけです。YAML の値も、使う側の `{{const}}` も、渡さなければ使えません。
- 渡し忘れをログに残すときは、[`<param>`](/tags/param) を書きます。
- 中身は、使う所に書けるタグにします。`<book>` の中で使うなら `<sheet>`、`<table>` の中で使うなら `<tr>` です。
- 中の `<img>` と `<import>` の `src` は、コンポーネントのファイルのフォルダーから見ます。
- いちばん外側が `<component>` でないとき、XML として読めないとき、自分自身を使っているときは、ブックを作らずに中止します。

属性の決まりです。

- リストやまとまりを渡すときは、`{{ 名前 }}` だけを書きます。前後に文字は付けられません。
- 直接書くリストの書き方は、[const のリスト](/template/const#literal)と同じです。`{{ [] }}` は空のリストです。`{{ }}` を付けずに `items="item1, item2"` と書くと、カンマの入ったただの文字になります。
- 式の中の文字は、`'…'` で囲みます。`"` は、属性の終わりの印だからです。
- `{{#if}}`、`{{#each}}`、`{{const}}` は、属性には書けません。
- YAML にない名前を渡すと、空を渡してログに残します。

## 例

行だけのコンポーネントを、`<table>` の中で使います。

```xml
<!-- components/list-row.xml -->
<component>
  <head>
    <param name="name" />
    <param name="value" type="number" />
  </head>
  <tr><td>{{ name }}</td><td type="number">{{ value }}</td></tr>
</component>
```

```xml
<!-- 使う側 -->
<book>
  <head>
    <import name="list-row" src="components/list-row.xml" />
  </head>
  <sheet name="sheet1">
    <table address="A1">
      <list-row name="item1" value="10" />
      <list-row name="item2" value="20" />
    </table>
  </sheet>
</book>
```
