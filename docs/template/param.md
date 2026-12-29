# 値の宣言（param）

YAML に書く値を、テンプレートに並べておきます。書き忘れや書き間違いが、ログに残ります。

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

`<book>` の `<head>` には YAML の値を、`<component>` の `<head>` には[コンポーネント](/components/#param)に渡す値を書きます。

| 属性 | 書くもの |
|---|---|
| `name` | キー。省略できません |
| `type` | 値の種類 |
| `value` | 省略したときの値 |

ログには、`「customer」がYAMLにありません。` や `「issued」は日付で書いてください: 来週` のように残ります。ブックは作ります。`<param>` を1つも書かなければ、何も調べません。

## 値の種類（type） {#type}

| `type` | 書く値 |
|---|---|
| `string`（書かないとき） | 文字 |
| `number` | 数値 |
| `date` | 日付 |
| `boolean` | `true` か `false` |
| `list` | リスト。中に `<param>` を書くと、項目のキーも調べます |
| `object` | まとまり。中に `<param>` を書くと、中のキーも調べます |
| `path` | ファイルの場所（[パスの基準](/components/paths)） |

## 省略できるようにする（value） {#optional}

| 書き方 | 省略したとき |
|---|---|
| `value="個"` | 「個」になる |
| `value=""` | 空になる。`{{#if}}` では「ない」とみなします |
| `type="list" value="['品名', '単価']"` | 2つの項目のリストになる |
| `type="object" value=""` | 空になる |

コンポーネントの `value` で足した値は、そのコンポーネントの中だけで使います。渡した元のリストやまとまりは変わりません。

`object` に書けるのは、`value=""` だけです。`value` のない `object` を省略すると、中の `<param>` の `value` でまとまりを作ります。`value` のないキーは、ログに残ります。
