# 値の宣言（param）

YAML にどんな値を書くかを、テンプレートの中に `<param>` で並べておきます。次の2つに役立ちます。

- テンプレートの上のほうを見るだけで、YAML に何を書けばよいかが分かります。
- YAML の書き間違いを、ログで知らせます。

`<param>` は、`<head>` の中に書きます。書けるのは、次の2か所です。

- `<book>` のすぐ下の `<head>`：YAML に書く値を並べます。
- `<component>` のすぐ下の `<head>`：[コンポーネント](/components)に渡す値を並べます（[書き方](/components#param)）。

`<param>` を1つも書かなければ、何も調べません。

## まず動かす {#start}

わざと書き間違えた YAML で試します。新しいフォルダーに、次の2つのファイルを作ります。

```xml
<!-- 見積書.xml -->
<book>
  <head>
    <param name="customer" />
    <param name="note" value="" />
    <param name="issued" type="date" />
    <param name="items" type="list">
      <param name="name" />
      <param name="price" type="number" />
      <param name="qty" type="number" />
    </param>
    <param name="shop" type="object">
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
      <tr>
        <td>{{ item.name }}</td>
        <td type="number">{{ item.price }}</td>
        <td type="number">{{ item.qty }}</td>
      </tr>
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

`見積書_打ち間違い.yaml` を選ぶと、ブックはできて、「ログ」シートに次のような記録が残ります。

- `「customer」がYAMLにありません。`
- `「custmer」は、テンプレートの<param>にありません。`
- `「issued」は日付で書いてください: 来週`

`custmer` を `customer` に、`来週` を `2027-01-31` に、`千二百円` を `1200` に直すと、問題は0件になります。

## 値の種類（type） {#type}

`name` には、YAML のキーを書きます。`name` は省略できません。`type` には、どんな値かを書きます。

| `type` | 書く値 |
|---|---|
| `string`（書かないとき） | 文字 |
| `number` | 数値 |
| `date` | 日付 |
| `boolean` | `true` か `false` |
| `list` | リスト |
| `object` | まとまり（字下げした `キー: 値`） |
| `path` | ファイルの場所（[パスの基準](/components#paths)） |

`list` と `object` は、中に `<param>` を書くと、項目やまとまりの中のキーも調べます。

## 省略できるようにする（value） {#optional}

`value` を書くと、YAML に書かなくてもログに残りません。書かなかったときは、`value` の値になります。

```xml
<param name="unit" value="個" />
```

`value=""` なら、空になります。`{{#if}}` では「ない」とみなすので、あるときだけ出す、という書き方ができます。

```xml
<param name="logo" type="path" value="" />
```

```xml
<!-- <sheet> の中 -->
{{#if logo}}<img address="A1" src="{{ logo }}" />{{/if}}
```

### リスト {#optional-list}

カンマで区切って書きます。`value=""` は、空のリストです。

```xml
<param name="headers" type="list" value="品名, 単価, 数量" />
```

### まとまり {#optional-object}

`object` に書けるのは、`value=""` だけです。

```xml
<param name="contact" type="object" value="">
  <param name="name" />
  <param name="tel" />
</param>
```

```xml
<!-- <sheet> の中 -->
{{#if contact}}<cell address="A5">担当: {{ contact.name }}</cell>{{/if}}
```

`contact` は、書かなくてもかまいません。書くときは、`name` と `tel` の両方が要ります。

中の `<param>` にも `value` を書けます。`object` に `value=""` がなければ、まとまりごと省略したときに、中の `value` でまとまりを作ります。`value` のないキーは、ログに残ります。
