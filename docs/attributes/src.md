# src

ファイルの場所です。それを書いたファイルのフォルダーから見て書きます。[`<img>`](/tags/img) の `src` に書きます。

```xml
<!-- book.xml -->
<book>
  {{import 'components/list-sheet.xml'}}

  <sheet name="sheet1">
    <img address="A1" src="images/image1.png"/>
  </sheet>
</book>
```

[`{{import}}`](/template/import) のファイルと、YAML の [`template`](/template/yaml) も、同じ決まりです。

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

コンポーネントに画像の場所を渡すときは、受け取る [`{{param}}`](/template/param) の種類を `path` にします。

```xml
<!-- book.xml。このファイルから見た場所を書く -->
<book>
  {{import 'components/list-sheet.xml'}}

  <list-sheet image="images/image1.png" />
</book>
```

```xml
<!-- components/list-sheet.xml -->
<component>
  {{param image: path}}

  <sheet name="sheet1">
    <img address="A1" src="{{ image }}"/>
  </sheet>
</component>
```

- 場所は、値を書いたファイルから見ます。`{{param image: path = 'image2.png'}}` の `=` の後ろに書いた場所は、その `{{param}}` を書いたファイルから見ます。
- いくつもの場所を配列で渡すときは、`{{param images: path[]}}` と書きます。
- 種類を `path` にしないと、ただの文字として渡ります。`<img>` を書いたコンポーネントのファイル（`list-sheet.xml`）から見た場所になるので、`book.xml` から見た場所を渡すと、画像が見つかりません。

## YAML に画像の場所を書く {#yaml}

`<book>` で受け取るときも、種類を `path` にします。

```yaml
# data/data1.yaml。このファイルから見た場所を書く
template: ../book.xml
image: ../images/image1.png
```

```xml
<!-- book.xml -->
<book>
  {{param image: path}}

  <sheet name="sheet1">
    <img address="A1" src="{{ image }}"/>
  </sheet>
</book>
```

`{{ image }}` は、そのままコンポーネントにも渡せます。
