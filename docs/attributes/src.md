# src

ファイルの場所です。それを書いたファイルのフォルダーから見て書きます。[`<img>`](/tags/img) と [`<import>`](/tags/import) に書けます。

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml" />
  </head>
  <sheet name="sheet1">
    <img address="A1" src="images/image1.png"/>
  </sheet>
</book>
```

YAML の [`template`](/template/yaml) も、同じ決まりです。

## 書き方 {#rule}

ファイルが次のように並んでいるとき、同じファイルでも、書く所によって書き方が変わります。`..` は、1つ上のフォルダーです。

```text
├─ book.xml
├─ images
│  └─ image1.png
├─ components
│  ├─ list-sheet.xml
│  └─ image2.png
└─ data
   └─ data1.yaml
```

| 書くファイル | 読みたいファイル | 書き方 |
|---|---|---|
| `book.xml` | `image1.png` | `images/image1.png` |
| `list-sheet.xml` | `image1.png` | `../images/image1.png` |
| `list-sheet.xml` | `image2.png` | `image2.png` |
| `book.xml` | `list-sheet.xml` | `components/list-sheet.xml` |
| `data1.yaml` | `book.xml` | `../book.xml` |

`C:\images\image1.png` のように、ドライブから始まる場所は、そのまま使います。

## 画像の場所を渡す {#path}

コンポーネントに画像の場所を渡すときは、受け取る `<param>` に `type="path"` を書きます。

```xml
<!-- book.xml。このファイルから見た場所を書く -->
<book>
  <head>
    <import src="components/list-sheet.xml" />
  </head>
  <list-sheet image="images/image1.png" />
</book>
```

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <param name="image" type="path" />
  </head>
  <sheet name="sheet1">
    <img address="A1" src="{{ image }}"/>
  </sheet>
</component>
```

- 場所は、値を書いたファイルから見ます。`<param>` の `value` に書いた場所は、その `<param>` を書いたファイルから見ます。
- いくつもの場所を配列で渡すときは、`type="array"` の中に、`name` のない [`<param type="path" />`](/tags/param#array) を書きます。
- `type="path"` を書かないと、ただの文字として渡ります。どのファイルに書いた場所か分からなくなるので、一番上のテンプレート（`book.xml`）のフォルダーから探します。
- コンポーネントの `<img>` の `src` は、`{{` で始まると渡された場所とみなし、`<book>` のファイルのフォルダーから探します。`../images/{{ name }}.png` のように文字で始めると、コンポーネントのファイルのフォルダーから探します。

## YAML に画像の場所を書く {#yaml}

`<book>` の `<head>` にも、`type="path"` を書きます。

```yaml
# data/data1.yaml。このファイルから見た場所を書く
template: ../book.xml
image: ../images/image1.png
```

```xml
<!-- book.xml -->
<book>
  <head>
    <param name="image" type="path" />
  </head>
  <sheet name="sheet1">
    <img address="A1" src="{{ image }}"/>
  </sheet>
</book>
```

`{{ image }}` は、そのままコンポーネントにも渡せます。
