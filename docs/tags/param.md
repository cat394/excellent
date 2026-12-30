# \<param>

受け取る値の名前と種類を並べます。渡し忘れや書き間違いを、ログで知るために書きます。`<book>` か `<component>` の [`<head>`](/tags/head) に書きます。

```xml
<book>
  <head>
    <param name="name1" />
    <param name="date1" type="date" />
    <param name="items" type="list">
      <param name="name" />
      <param name="value" type="number" />
    </param>
  </head>
  …
</book>
```

| 書く所 | 調べる値 |
|---|---|
| `<book>` の `<head>` | YAML の値 |
| `<component>` の `<head>` | 使う側のタグの[属性](/tags/component#attributes)で渡した値 |

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| `name` | [文字](/attributes/values#text) | `title` | はい | キー |
| [`type`](#type) | [型](#type) | `number` | | 値の種類。省略すると `string` |
| [`value`](#value) | [文字](/attributes/values#text) | `item1` | | 値を省略したときに使う値 |

### type {#type}

| 値 | 受け取る値 |
|---|---|
| `string` | 文字 |
| `number` | 数値 |
| `date` | 日付 |
| `boolean` | `true` か `false` |
| `list` | リスト。中に `<param>` を書くと、項目のキーも調べる |
| `object` | まとまり。中に `<param>` を書くと、中のキーも調べる |
| `path` | ファイルの場所（[`src`](/attributes/src#path)） |

### value {#value}

| 書き方 | 省略したとき |
|---|---|
| `value="item1"` | `item1` になる |
| `value=""` | 空になる。`{{#if}}` では「ない」とみなす |
| `type="list" value="['item1', 'item2']"` | 2つの項目のリストになる |
| `type="list" value=""` | 空のリストになる |
| `type="object" value=""` | 空になる |

- `value` のない `<param>` の値を省略すると、ログに残します。
- `object` に書けるのは、`value=""` だけです。`value` のない `object` を省略すると、中の `<param>` の `value` でまとまりを作ります。
- `value` で足した値は、そのコンポーネントの中だけで使います。渡した元のリストやまとまりは変わりません。

## 許可する内容

- `type` が `list` か `object` のとき：0個以上の `<param>`（項目や、中のキー）
- ほかの `type` のとき：なし

## メモ

- 合わない値は、ログに残すだけです。その値のまま、ブックを作ります。
- `<param>` に書いていないキーが渡されたときも、ログに残します。
- 空の値は、どの `type` でも許します。
- `<param>` を1つも書かなければ、何も調べません。値はそのまま使えます。

| ログ | 原因 |
|---|---|
| `「name1」がYAMLにありません。` | YAML に書いていない |
| `<list-sheet>の「title」が渡されていません。` | 使う側のタグに、属性を書いていない |
| `「date1」は日付で書いてください: abc` | `type` と合わない |
| `「name2」は、テンプレートの<param>にありません。` | キーの書き間違いか、`<param>` の書き忘れ |

## 例

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <param name="title" />
    <!-- value があるので、省略できる -->
    <param name="unit" value="unit1" />
    <param name="items" type="list" value="" />
  </head>
  <sheet name="{{ title }}">
    <cell address="A1">{{ unit }}</cell>
    <table address="A3">
      {{#each items as item}}<tr><td>{{ item.name }}</td></tr>{{/each}}
    </table>
  </sheet>
</component>
```

```xml
<!-- 使う側。unit は unit1、items は空のリストになる -->
<book>
  <head>
    <import src="components/list-sheet.xml" />
  </head>
  <list-sheet title="sheet1" />
</book>
```
