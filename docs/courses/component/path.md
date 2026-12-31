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
    <!-- 失敗する例。type="path" を書き忘れている -->
    <param name="other"/>
  </head>
  <!-- 直接書くときは、image-cell.xml から見たパス -->
  <img address="A1" src="mark.png"/>
  <!-- 入る。渡した book.xml のフォルダーから探す -->
  <img address="B1" src="{{ image }}"/>
  <!-- 見つからない。components フォルダーの中を探す -->
  <img address="C1" src="{{ other }}"/>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/image-cell.xml"/>
  </head>
  <sheet name="sheet1">
    <!-- 2つとも、book.xml から見たパス。
         image は入り、other は見つからない -->
    <image-cell image="images/image1.png" other="images/image1.png"/>
    <!-- 失敗する例。image に ../images/image1.png を渡す。
         image-cell.xml から見たパスなので、見つからない -->
  </sheet>
</book>
```

同じ `images/image1.png` を渡しても、`<param>` の書き方で、探し始める所が変わります。

| `<param>` | 探し始める所 | 画像 |
|---|---|---|
| `<param name="image" type="path"/>` | `book.xml` のあるフォルダー | 入る |
| `<param name="other"/>` | `image-cell.xml` のある `components` フォルダー | 見つからない |

- 見つからない画像は入れずに、ブックを作ります。「ログ」シートに `画像が見つかりません: …` と、探した場所が残ります。
- YAML に書いたパスは、`<book>` の `<param>` に `type="path"` を書くと、YAML のファイルから見たパスになります。
- 省略したときの画像は、`<param name="image" type="path" value="mark.png"/>` のように書きます。`value` は、`<param>` を書いたファイルから見たパスです。

詳しくは、[`src`](/attributes/src#path)を参照してください。
