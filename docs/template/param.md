# 値の宣言（param）

テンプレートの `<head>` に、YAMLに書く値を `<param>` で並べます。テンプレートを開けば、YAMLに何を書けばよいかが分かります。書き間違いも、ログで見つけられます。

次の2つのファイルを新しいフォルダーに作り、`見積書_打ち間違い.yaml` を選ぶと試せます。

```xml
<!-- 見積書.xml -->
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
  <sheet name="見積書">
    <cell address="A1">{{ customer }} 御中</cell>
    <cell address="A2" type="date">{{ issued }}</cell>
    <cell address="A3">{{ shop.name }}　TEL {{ shop.tel }}</cell>
    <table address="A5" class="border">
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td type="number">{{ item.price }}</td><td type="number">{{ item.qty }}</td></tr>
      {{/each}}
    </table>
    {{#if note}}<cell address="A+2">{{ note }}</cell>{{/if}}
  </sheet>
</book>
```

```yaml
# 見積書_打ち間違い.yaml
template: 見積書.xml
custmer: 株式会社A     # <param> にないキー → ログに残る（customer もないと残る）
issued: 来週           # 日付でない → ログに残る
items:
  - name: 部品A
    price: 千二百円    # 数値でない → ログに残る
    qty: 3
shop:
  name: サンプル商事
  tel: 03-0000-0000
```

ブックはでき、「ログ」シートに次のような記録が残ります。

- `「customer」がYAMLにありません。`
- `「custmer」は、テンプレートの<param>にありません。`
- `「issued」は日付で書いてください: 来週`

`custmer` を `customer` に、`来週` を `2027-01-31` に、`千二百円` を `1200` に直すと、問題は0件になります。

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
```

```xml
<!-- <sheet> の中 -->
{{#if logo}}<img address="A1" src="{{ logo }}" />{{/if}}                  <!-- あるときだけ画像を出す -->
{{#if contact}}<cell address="A5">担当: {{ contact.name }}</cell>{{/if}}
```
