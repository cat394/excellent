# 値の宣言（param）

テンプレートの `<head>` に、YAMLに書く値を `<param>` で並べます。テンプレートを開けば、YAMLに何を書けばよいかが分かります。

```xml
<book>
  <head>
    <param name="customer" />                <!-- YAMLに書く値 -->
    <param name="note" value="" />           <!-- 省略すると空 -->
    <param name="issued" type="date" />      <!-- 日付で書く -->
    <param name="items" type="list">         <!-- リストと、項目のキー -->
      <param name="name" />
      <param name="price" type="number" />
      <param name="qty" type="number" />
    </param>
    <param name="shop" type="object">        <!-- まとまりと、中のキー -->
      <param name="name" />
      <param name="tel" />
    </param>
  </head>
  …
</book>
```

```yaml
template: 見積書.xml
custmer: 株式会社A     # <param> にないキー → ログに残る（customer もないと残る）
issued: 来週           # 日付でない → ログに残る
items:
  - name: 部品A
    price: 千二百円    # 数値でない → ログに残る
    qty: 3
```

| 属性 | 説明 |
|---|---|
| `name`(必須) | YAMLのキー |
| `type` | `string`（省略時）/ `number` / `date` / `boolean`（true・false）/ `list` / `object`（字下げした `キー: 値` のまとまり）/ `path`（ファイルの場所。[パスの基準](/components#paths)） |
| `value` | 省略したときの値。書くとYAMLで省略できます。`list` はカンマ区切り（`value="品名, 単価, 数量"`、`value=""` は空のリスト）。`object` には `value=""` だけ使えます |

- `object` の中の `<param>` にも `value` を書けます。`value=""` のない `object` をまとまりごと省略すると、中の `value` でまとまりを作ります（`value` のないキーはログに残ります）。
- 合わないものはログに残し、ブックは作ります。
- `<param>` を1つも書かなければ、照らし合わせません。

## 省略できるようにする

`value=""` と書くと、省略してもログに残りません。省略した値は空になり、`{{#if}}` では「ない」とみなします。どの `type` でも同じです。

```xml
<param name="logo" type="path" value="" />
<param name="contact" type="object" value="">    <!-- 書くときは、name と tel が要る -->
  <param name="name" />
  <param name="tel" />
</param>
…
{{#if logo}}<img address="A1" src="{{ logo }}" />{{/if}}                  <!-- あるときだけ画像を出す -->
{{#if contact}}<cell address="A5">担当: {{ contact.name }}</cell>{{/if}}
```
