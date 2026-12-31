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

`<param>` の書き方で、`images/image1.png` を探し始める所が変わります。

| `<param>` | 探し始める所 | 画像 |
|---|---|---|
| `<param name="image" type="path"/>` | `book.xml` のあるフォルダー | 入る |
| `<param name="image"/>` | `image-cell.xml` のある `components` フォルダー | 見つからない |

- YAML に書いたパスは、`<book>` の `<param>` に `type="path"` を書くと、YAML のファイルから見たパスになります。
- 省略したときの画像は、`<param name="image" type="path" value="mark.png"/>` のように書きます。`value` は、`<param>` を書いたファイルから見たパスです。

詳しくは、[`src`](/attributes/src#path)を参照してください。
