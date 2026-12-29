# \<param>

受け取る値を並べておきます。渡し忘れや書き間違いが、ログに残ります。[`<head>`](/tags/head) に書きます。

```xml
<book>
  <head>
    <param name="customer" />
    <param name="issued" type="date" />
    <param name="note" value="" />
    <param name="items" type="list">
      <param name="name" />
      <param name="price" type="number" />
    </param>
  </head>
  …
</book>
```

`<book>` の `<head>` には YAML の値を、`<component>` の `<head>` には[コンポーネント](/tags/component#attributes)に渡す値を書きます。

| 属性 | 書くもの |
|---|---|
| `name` | キー。省略できません |
| [`type`](#type) | 値の種類 |
| [`value`](#value) | 省略したときの値 |

ログには、`「customer」がYAMLにありません。` や `「issued」は日付で書いてください: 来週` のように残ります。ブックは作ります。`<param>` を書かなくても値は渡せますが、何も調べません。

## type

| `type` | 書く値 |
|---|---|
| `string`（書かないとき） | 文字 |
| `number` | 数値 |
| `date` | 日付 |
| `boolean` | `true` か `false` |
| `list` | リスト。中に `<param>` を書くと、項目のキーも調べます |
| `object` | まとまり。中に `<param>` を書くと、中のキーも調べます |
| `path` | ファイルの場所（[`src`](/attributes/src#path)） |

## value

書いておくと、その値を省略できます。

| 書き方 | 省略したとき |
|---|---|
| `value="個"` | 「個」になる |
| `value=""` | 空になる。`{{#if}}` では「ない」とみなします |
| `type="list" value="['品名', '単価']"` | 2つの項目のリストになる |
| `type="object" value=""` | 空になる |

コンポーネントの `value` で足した値は、そのコンポーネントの中だけで使います。渡した元のリストやまとまりは変わりません。

`object` に書けるのは、`value=""` だけです。`value` のない `object` を省略すると、中の `<param>` の `value` でまとまりを作ります。`value` のないキーは、ログに残ります。
