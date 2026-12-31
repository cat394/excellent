# 画像のパスを渡す

**外部からパスを受け取る `<param>` には、基本的に `type="path"` を書きます。** 使う側は、自分のファイルから見たパスを、そのまま渡せます。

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
  <head>
    <param name="image" type="path"/>
  </head>
  <!-- image-cell.xml から見たパス -->
  <img address="A1" src="mark.png"/>
  <!-- 渡されたパス -->
  <img address="B1" src="{{ image }}"/>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/image-cell.xml"/>
  </head>
  <sheet name="sheet1">
    <!-- book.xml から見たパス -->
    <image-cell image="images/image1.png"/>
  </sheet>
</book>
```

- YAML に書いたパスは、`<book>` の `<param>` に `type="path"` を書くと、YAML のファイルから見たパスになります。
- 省略したときの画像は、`<param name="image" type="path" value="mark.png"/>` のように書きます。`value` は、`<param>` を書いたファイルから見たパスです。

詳しくは、[`src`](/attributes/src#path)を参照してください。

## 注意事項 {#notes}

`type="path"` を書き忘れると、コンポーネントのあるフォルダーから探すので、画像が見つかりません。

```xml
<!-- components/no-path.xml -->
<component>
  <head>
    <!-- type="path" がない -->
    <param name="image"/>
  </head>
  <img address="A1" src="{{ image }}"/>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/no-path.xml"/>
  </head>
  <sheet name="sheet1">
    <!-- components/images/image1.png を探す -->
    <no-path image="images/image1.png"/>
  </sheet>
</book>
```

| `<param>` | 探し始める所 | 画像 |
|---|---|---|
| `<param name="image" type="path"/>` | `book.xml` のあるフォルダー | 入る |
| `<param name="image"/>` | `no-path.xml` のある `components` フォルダー | 見つからない |

`type="path"` を書いたときに、コンポーネントから見たパスを渡しても、見つかりません。

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/image-cell.xml"/>
  </head>
  <sheet name="sheet1">
    <!-- book.xml から見て、1つ上のフォルダーの images を探す -->
    <image-cell image="../images/image1.png"/>
  </sheet>
</book>
```

どちらも、画像を入れずにブックを作ります。「ログ」シートには、`画像が見つかりません: …` と、探した場所が残ります。
