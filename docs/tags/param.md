# \<param>

受け取る値の名前と種類を並べます。渡し忘れや書き間違いを、ログで知るために書きます。`<book>` か `<component>` の [`<head>`](/tags/head) に書きます。

```xml
<book>
  <head>
    <param name="name1" />
    <param name="date1" type="date" />
    <param name="items" type="array">
      <param name="name" />
      <param name="value" type="number" />
    </param>
  </head>
  <sheet name="sheet1">
    <cell address="A1">{{ name1 }}</cell>
  </sheet>
</book>
```

| 書く所 | 調べる値 |
|---|---|
| `<book>` の `<head>` | YAML の値 |
| `<component>` の `<head>` | 使う側のタグの[属性](/tags/component#attributes)で渡した値 |

## 属性

| 属性 | 内容 | 値 | 必須 |
|---|---|---|---|
| `name` | キー | [文字](/attributes/values#text) | はい。[配列の値](#array)を表すときは書かない |
| [`type`](#type) | 値の種類。省略すると `string` | [型](#type) | いいえ |
| [`value`](#value) | 値を省略したときに使う値。書くと、オプションの値になる | [文字](/attributes/values#text) | いいえ |

### type {#type}

| 値 | 受け取る値 |
|---|---|
| `string` | 文字 |
| `number` | 数値 |
| `date` | 日付 |
| `boolean` | `true` か `false` |
| `array` | 配列。中に `<param>` を書くと、[中身](#array)も調べる |
| `object` | オブジェクト。中に `<param>` を書くと、中のキーも調べる |
| `path` | ファイルの場所（[`src`](/attributes/src#path)） |

### 配列の中身 {#array}

配列の中身は、`type="array"` の中に書きます。

```xml
<!-- オブジェクトの配列。[{name: 'item1', value: 10}] -->
<param name="items" type="array">
  <param name="name" />
  <param name="value" type="number" />
</param>

<!-- 値だけの配列。[10, 20] -->
<param name="values" type="array">
  <param type="number" />
</param>
```

| 中の `<param>` | 表すもの | 書ける数 |
|---|---|---|
| `name` がある | 項目のキー | 1つ以上 |
| `name` がない | 項目の値 | 1つ |

- `name` のある `<param>` と、ない `<param>` は、一緒に書けません。
- `name` のない `<param>` の `value` は使いません。
- 中に何も書かなければ、中身は調べません。

### value {#value}

`value` を書いた `<param>` は、オプションの値になります。値を渡さなくても、ログに残しません。

| 書き方 | 省略したとき |
|---|---|
| `value="item1"` | `item1` になる |
| `value=""` | 空になる。`{{#if}}` では `false` として扱う |
| `type="array" value="['item1', 'item2']"` | 2つの項目の配列になる |
| `type="array" value=""` | 空の配列になる |
| `type="object" value=""` | 空になる |

- `value` のない `<param>` の値を省略すると、ログに残します。
- `object` に書けるのは、`value=""` だけです。`value` のない `object` を省略すると、中の `<param>` の `value` でオブジェクトを作ります。
- `value` で足した値は、そのコンポーネントの中だけで使います。渡した元の配列やオブジェクトは変わりません。

## 許可する内容

- `type` が `array` か `object` のとき：0個以上の `<param>`（[配列の中身](#array)や、オブジェクトのキー）
- ほかの `type` のとき：なし

## メモ

- 合わない値は、ログに残すだけです。その値のまま、ブックを作ります。
- `<param>` に書いていないキーが渡されたときも、ログに残します。YAML の `template` は、書かなくてもかまいません。
- `<param>` を1つも書かなければ、何も調べません。値はそのまま使えます。
- 空の文字（`""`）は、`array` と `object` のほかの `type` では、そのまま受け取ります。
- 配列の中のほかで `name` がないとき、同じ `name` が2つあるとき、`type` が表にないときは、ログに残します。

| ログ | 原因 |
|---|---|
| `「name1」がYAMLにありません。` | YAML に書いていない |
| `<list-sheet>の「title」が渡されていません。` | 使う側のタグに、属性を書いていない |
| `「date1」は日付で書いてください: abc` | `type` と合わない |
| `「values」の2番目は数値で書いてください: abc` | 配列の2つ目の値が、`type` と合わない |
| `「name2」は、テンプレートの<param>にありません。` | キーの書き間違いか、`<param>` の書き忘れ |

## 例

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <param name="title" />
    <!-- 省略すると unit1 になる -->
    <param name="unit" value="unit1" />
  </head>
  <sheet name="{{ title }}">
    <cell address="A1">{{ unit }}</cell>
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<book>
  <head>
    <import src="components/list-sheet.xml" />
  </head>
  <list-sheet title="sheet1" />
  <list-sheet title="sheet2" unit="unit2" />
</book>
```
