# excellent

XML から、Excel のブックを作る VBA マクロです。

[ドキュメントのサイト](https://cat394.github.io/excellent/)

- [使い方](https://cat394.github.io/excellent/guide/getting-started)：ダウンロードと準備
- [チュートリアル](https://cat394.github.io/excellent/guide/tutorial)：作りながら覚える
- [変更履歴](CHANGELOG.md)

> [!WARNING]
> ダウンロードは、[最新のリリース](https://github.com/cat394/excellent/releases/latest)の `excellent-バージョン.zip` を使ってください。「Source code」や、緑の「Code」ボタンの「Download ZIP」は、マクロが文字化けします。

## 概要

ブックの中身を、HTML に似た XML で書きます。

```xml
<!-- 挨拶.xml -->
<book>
  <sheet name="挨拶">
    <cell address="A1">こんにちは</cell>
  </sheet>
</book>
```

マクロを実行してこのファイルを選ぶと、`挨拶.xlsx` ができます。「挨拶」シートの A1 に「こんにちは」と入っています。

### 表

表は `<table>` で書きます。`address` は、表の左上のセルです。

```xml
<table address="A3">
  <tr><th>品名</th><th>金額</th></tr>
  <tr><td>りんご</td><td>150</td></tr>
  <tr><td>みかん</td><td>80</td></tr>
</table>
```

A3 から B5 に、見出しと2行の表が入ります。

### スタイル

見た目は、Tailwind CSS のように `class` で付けます。

```xml
<table address="A3" class="border">
  <tr class="font-bold text-center bg-[#E2EEDA]"><th>品名</th><th>金額</th></tr>
  <tr><td>りんご</td><td>150</td></tr>
  <tr><td>みかん</td><td class="text-[#C00000]">80</td></tr>
</table>
```

表の全部のセルに罫線が付きます。見出しは、薄い緑の背景に、中央揃えの太字です。みかんの金額だけ、赤い文字になります。

### 値を埋め込む

値を YAML に分けると、XML をテンプレートとして使い回せます。マクロでは、YAML のほうを選びます。

```yaml
# 見積書_A社.yaml
template: 見積書.xml
customer: 株式会社A
items:
  - name: りんご
    price: 150
  - name: みかん
    price: 80
```

```xml
<!-- 見積書.xml -->
<book>
  <sheet name="見積書">
    <cell address="A1">{{ customer }} 御中</cell>
    <table address="A3">
      {{#each items as item}}
      <tr>
        <td>{{ item.name }}</td>
        <td>{{ item.price }}</td>
        <td>{{#if item.price >= 100}}送料無料{{/if}}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

| 書き方 | すること |
|---|---|
| `{{ 式 }}` | 値や、`{{ item.price * 2 }}` のような計算の結果を出す |
| `{{#each}}` | リストの項目の数だけくり返す |
| `{{#if}}` | 条件に合うときだけ出す |

A1 は「株式会社A 御中」になり、表は2行できます。「送料無料」と出るのは、りんごの行だけです。

### コンポーネント

くり返し使う部分は、別のファイルに分けて、タグとして使えます。

```xml
<!-- item-row.xml -->
<component>
  <head>
    <param name="name" />
    <param name="price" />
  </head>
  <tr><td>{{ name }}</td><td>{{ price }}</td></tr>
</component>
```

```xml
<book>
  <head>
    <import name="item-row" src="item-row.xml" />
  </head>
  <sheet name="見積書">
    <table address="A1">
      <item-row name="りんご" price="150" />
      <item-row name="みかん" price="80" />
    </table>
  </sheet>
</book>
```

`<param>` は、受け取る値です。`<item-row>` を書いた所に、値の入った `<tr>` が入ります。

ほかにできることは、[ドキュメントのサイト](https://cat394.github.io/excellent/)にあります。
