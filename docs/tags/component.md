# \<component>

コンポーネントを表します。同じ形のシートや行を別のファイルに分け、タグとして何度も使うために書きます。そのファイルのいちばん外側に書きます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <cell address="A1">cell1</cell>
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<book>
  {{import 'components/list-sheet.xml'}}

  <list-sheet title="sheet1" />
  <list-sheet title="sheet2" />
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
| 配列、オブジェクト | `items="{{ items }}"` |
| 配列を直接書く | `items="{{ ['item1', 'item2'] }}"` |
| 選んだ配列 | `items="{{ flag ? items : [] }}"` |
| 関数が返す配列 | `items="{{ dates(start, end) }}"` |

- 配列やオブジェクトを渡すときは、`{{ }}` だけを書きます。前後に文字は付けられません。
- 直接書く配列とオブジェクトの書き方は、[const](/template/const#literal)と同じです。`{{ [] }}` は空の配列です。`{{ }}` を付けずに `items="item1, item2"` と書くと、カンマの入ったただの文字になります。
- 式の中の文字は、`'…'` で囲みます。`"` は、属性の終わりの印だからです。
- #ifブロック、#eachブロック、const宣言は、属性には書けません。
- YAML にない名前を渡すと、空を渡してログに残します。

## 渡した値で見た目を変える {#head-value}

コンポーネントの [`<class>`](/tags/class) と [`<var>`](/tags/var) の `value` に、渡した値を書けます。

```xml
<!-- components/title-cell.xml -->
<component>
  {{param title: string}}
  {{param color: string = '#E2EEDA'}}

  <head>
    <class name="t-title" value="bg-[{{ color }}] font-bold" />
  </head>
  <cell address="A1" class="t-title">{{ title }}</cell>
</component>
```

- 使うたびに、そのとき渡した値になります。`color` を渡さなければ、param宣言の `=` の後ろの値を使います。
- `{{ flag ? 'font-bold' : 'text-[#7F7F7F]' }}` のような[式](/template/expression)も書けます。
- 使えるのは、属性で渡した値だけです。コンポーネントの中の const宣言は使えません。

## 許可する内容

- 0個以上の [import宣言](/template/import)と [param宣言](/template/param)。一番初めに書く
- 1つの [`<head>`](/tags/head)（省略可）
- 使う所に書けるタグ（`<sheet>`、`<table>`、`<tr>` など）
- 0個以上の [`<slot />`](/tags/slot)

## メモ

- 中で使えるのは、属性で渡した値だけです。YAML の値も、使う側の const宣言も、渡さなければ使えません。
- `<head>` の `<rule>` と `<condition>` の中では、渡した値を `{{ }}` で使えます。`<class>` と `<var>` の `value` では使えません。
- 渡し忘れをログに残すときは、[param宣言](/template/param)を書きます。
- 中身は、使う所に書けるタグにします。`<book>` の中で使うなら `<sheet>`、`<table>` の中で使うなら `<tr>` です。
- 中の `<img>` の `src` と、import宣言のファイルの場所は、コンポーネントのファイルのフォルダーから見ます。
- 機能ごとのサンプルコードは、[コンポーネントの機能](/courses/component/)を参照してください。
- 名前のスコープについては、[スコープ](/scope)を参照してください。
- いちばん外側が `<component>` でないとき、XML として読めないとき、自分自身を使っているときは、ブックを作らずに中止します。

## 例

```xml
<!-- components/list-row.xml -->
<component>
  {{param name: string}}
  {{param value: number}}

  <tr><td>{{ name }}</td><td type="number">{{ value }}</td></tr>
</component>
```

```xml
<!-- 使う側 -->
<book>
  {{import 'components/list-row.xml'}}

  <sheet name="sheet1">
    <table address="A1">
      <list-row name="item1" value="10" />
      <list-row name="item2" value="20" />
    </table>
  </sheet>
</book>
```
