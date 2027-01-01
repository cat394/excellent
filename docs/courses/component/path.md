# 画像のパスを渡す

**外部からパスを受け取る param宣言の種類は、基本的に `path` にします。** 使う側は、自分のファイルから見たパスを、そのまま渡せます。

```text
book.xml
images
└─ image1.png  ← book.xml から渡す画像
components
├─ image-cell.xml
└─ mark.png  ← image-cell.xml に直接書く画像
```

```xml
<!-- components/image-cell.xml -->
<component>
  {{param image: path}}

  <!-- image-cell.xml から見たパス -->
  <img address="A1" src="mark.png"/>
  <!-- 渡されたパス -->
  <img address="B1" src="{{ image }}"/>
</component>
```

```xml
<!-- book.xml -->
<book>
  {{import 'components/image-cell.xml'}}

  <sheet name="sheet1">
    <!-- book.xml から見たパス -->
    <image-cell image="images/image1.png"/>
  </sheet>
</book>
```

- YAML に書いたパスは、`<book>` の param宣言の種類を `path` にすると、YAML のファイルから見たパスになります。
- 省略したときの画像は、`{{param image: path = 'mark.png'}}` のように書きます。`=` の後ろは、param宣言を書いたファイルから見たパスです。

詳しくは、[`src`](/attributes/src#path)を参照してください。

## 注意事項 {#notes}

`type="path"` を書き忘れると、コンポーネントのあるフォルダーから探すので、画像が見つかりません。

```xml
<!-- components/no-path.xml -->
<component>
  <!-- type="path" がない -->
  {{param image: string}}

  <img address="A1" src="{{ image }}"/>
</component>
```

```xml
<!-- book.xml -->
<book>
  {{import 'components/no-path.xml'}}

  <sheet name="sheet1">
    <!-- components/images/image1.png を探す -->
    <no-path image="images/image1.png"/>
  </sheet>
</book>
```

| param宣言 | 探し始める所 | 画像 |
|---|---|---|
| `{{param image: path}}` | `book.xml` のあるフォルダー | 入る |
| `{{param image: string}}` | `no-path.xml` のある `components` フォルダー | 見つからない |

`type="path"` を書いたときに、コンポーネントから見たパスを渡しても、見つかりません。

```xml
<!-- book.xml -->
<book>
  {{import 'components/image-cell.xml'}}

  <sheet name="sheet1">
    <!-- book.xml から見て、1つ上のフォルダーの images を探す -->
    <image-cell image="../images/image1.png"/>
  </sheet>
</book>
```

どちらも、画像を入れずにブックを作ります。「ログ」シートには、`画像が見つかりません: …` と、探した場所が残ります。
