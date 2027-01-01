# param

`{{param 名前: 種類 = 値}}` は、ファイルが受け取る値の名前と種類を決めます。渡し忘れや書き間違いに、ログで気づくために書きます。

```xml
<book>
  {{param name1: string}}
  {{param date1: date}}
  {{param items: {name: string, value: number}[]}}

  <sheet name="sheet1">…</sheet>
</book>
```

- `<book>` か `<component>` のすぐ中の、一番初めに書きます。`<head>` よりも前です。[`{{import}}`](/template/import) とは、どちらを先に書いてもかまいません。
- `<book>` では YAML の値を、`<component>` では使う側のタグの[属性](/tags/component#attributes)で渡した値を確かめます。
- 合わない値は、ログに残すだけです。その値のまま、ブックを作ります。
- 1つも書かなければ、何も確かめません。値はそのまま使えます。

## 種類 {#type}

| 書き方 | 受け取る値 |
|---|---|
| `string` | 文字 |
| `number` | 数値 |
| `date` | 日付 |
| `boolean` | `true` か `false` |
| `path` | ファイルの場所。書いたファイルのフォルダーから見る（[ファイルの場所](/attributes/src#path)） |
| `string[]` | 文字の配列。`[]` は、どの種類の後ろにも付けられる |
| `{name: string, value: number}` | オブジェクト。キーの種類も確かめる |
| `{name: string, value: number}[]` | オブジェクトの配列 |
| `array` | 配列。中身は確かめない |
| `object` | オブジェクト。中身は確かめない |
| 書かない（`{{param name1}}`） | どんな値でもよい |

- `{ }` に書いていないキーが渡されると、ログに残します。一部のキーだけを使うときは、`array` か `object` にします。
- 長くなるときは、途中で改行できます。

```xml
{{param items: {
  name: string,
  value: number,
}[]}}
```

## 省略したときの値 {#default}

| 書き方 | 省略したとき |
|---|---|
| `{{param name1: string}}` | 空になり、ログに残す |
| `{{param name1?: string}}` | 空になる。配列なら、空の配列になる |
| `{{param name1: string = 'item1'}}` | `item1` になる |

- `=` の後ろには、[式](/template/expression)を書きます。文字は引用符で囲みます。先に書いた `{{param}}` の値も使えます（`{{param end: date = start}}`）。
- キーにも書けます（`{{param items: {name: string, unit: string = 'unit1'}[]}}`）。オブジェクトを丸ごと省略すると、キーの `=` の値で作ります。
- `?` と `=` は、一緒に書けません。
- `?` を付けると、空の文字や空の配列を渡しても、省略したのと同じになります。
- 足した値は、そのファイルの中だけで使います。渡した元の配列やオブジェクトは変わりません。

## 種類を書く所 {#where}

同じ値をいくつものコンポーネントに渡すときは、次の2か所に種類を書けば足ります。

- 最初に値を受け取るファイル
- 中身を使うファイル

間の、渡すだけのファイルでは、種類を省けます。

```xml
<!-- list-sheet.xml。items を list-table に渡すだけ -->
<component>
  {{import 'list-table.xml'}}
  {{param items}}

  <sheet name="sheet1">
    <list-table items="{{ items }}" />
  </sheet>
</component>
```

途中で値が変わっていないかを確かめたいときは、間のファイルにも書きます。

## メモ

- YAML の `template` は、`{{param}}` に書かなくてもかまいません。
- 種類を決めていても、空の文字（`''`）は、配列とオブジェクトのほかでは、そのまま受け取ります。
- 名前に、`true`、`false`、`and`、`or` は使えません。
- 表にない種類（`{{param name1: text}}`）は、ログに残し、値を確かめません。
- 書く所や形が違うとき、同じ名前が2つあるときは、ブックを作らずに中止します。

| ログ | 原因 |
|---|---|
| `「name1」がYAMLにありません。` | YAML に書いていない |
| `<list-sheet>の「title」が渡されていません。` | 使う側のタグに、属性を書いていない |
| `「date1」は日付で書いてください: abc` | 種類と合わない |
| `「items」の2番目の「value」は数値で書いてください: abc` | 配列の2つ目の値が、種類と合わない |
| `「name2」は、テンプレートの{{param}}にありません。` | キーの書き間違いか、`{{param}}` の書き忘れ |

## 例

```xml
<!-- components/list-sheet.xml -->
<component>
  {{param title: string}}
  <!-- 省略すると unit1 になる -->
  {{param unit: string = 'unit1'}}

  <sheet name="{{ title }}">
    <cell address="A1">{{ unit }}</cell>
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<book>
  {{import 'components/list-sheet.xml'}}

  <list-sheet title="sheet1" />
  <list-sheet title="sheet2" unit="unit2" />
</book>
```
