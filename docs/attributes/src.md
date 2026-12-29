# src

ファイルの場所です。**それを書いたファイルのフォルダー**から見て書きます。

```xml
<img address="E1" src="images/logo.png"/>
<import name="company-header" src="components/company-header.xml" />
```

[`<img>`](/tags/img) と [`<import>`](/tags/import) に書けます。YAML の [`template`](/template/yaml) も、同じ決まりです。

## 書き方 {#rule}

たとえば、次のようにファイルを置いたとします。

```text
見積書
├─ 見積書.xml
├─ images
│  └─ logo.png
├─ components
│  ├─ company-header.xml
│  └─ stamp.png
└─ data
   └─ A社.yaml
```

同じ `logo.png` でも、書くファイルによって書き方が変わります。`..` は、1つ上のフォルダーです。

| 書くファイル | 読みたいファイル | 書き方 |
|---|---|---|
| `見積書.xml` | `logo.png` | `src="images/logo.png"` |
| `company-header.xml` | `logo.png` | `src="../images/logo.png"` |
| `company-header.xml` | `stamp.png` | `src="stamp.png"` |
| `見積書.xml` | `company-header.xml` | `src="components/company-header.xml"` |
| `A社.yaml` | `見積書.xml` | `template: ../見積書.xml` |

`company-header.xml` をどこから使っても、`stamp.png` は `components` フォルダーから読みます。

## 画像の場所を渡す {#path}

コンポーネントに画像の場所を渡すときは、受け取る `<param>` に `type="path"` を書きます。

```xml
<!-- 見積書.xml -->
<company-header logo="images/logo.png" />
```

```xml
<!-- components/company-header.xml -->
<component>
  <head>
    <param name="logo" type="path" />
  </head>
  <img address="B2" src="{{ logo }}" />
</component>
```

場所は、**値を書いたファイル**から見て書きます。`logo` は `見積書.xml` に書いたので、`images/logo.png` です。

`<param>` の `value` に書いた場所は、その `<param>` を書いたファイルから見ます。

## YAML に画像の場所を書く {#yaml}

YAML の値を受け取る `<book>` の `<head>` にも、`type="path"` を書きます。

```yaml
# data/A社.yaml
template: ../見積書.xml
logo: ../images/logo.png
```

```xml
<!-- 見積書.xml の <book> の <head> -->
<param name="logo" type="path" />
```

`logo` は `A社.yaml` から見た場所になります。そのまま `<company-header logo="{{ logo }}" />` と渡せます。

> [!NOTE] メモ
> `type="path"` を書かないと、ただの文字として渡ります。どのファイルに書いた場所なのかが分からなくなるので、一番上のテンプレート（`見積書.xml`）のフォルダーから探します。
