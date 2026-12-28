# excellent

XML から、Excel のブックを作る VBA マクロです。

見積書や手順書のように、形が同じで値だけが違うブックを、何枚も作るのに向いています。Excel だけで動き、ほかのソフトは要りません。

[ドキュメントのサイト](https://cat394.github.io/excellent/)

- [使い方](https://cat394.github.io/excellent/guide/getting-started)：ダウンロードと準備
- [チュートリアル](https://cat394.github.io/excellent/guide/tutorial)：作りながら覚える
- [変更履歴](CHANGELOG.md)

## 動く環境

Windows の Excel で動きます。Mac の Excel と、ブラウザーの Excel では動きません。

テストした環境：Microsoft® Excel® for Microsoft 365 MSO (Version 2612 Build 16.0.20729.20100) 64-bit

## 試す

1. [最新のリリース](https://github.com/cat394/excellent/releases/latest)の `excellent-バージョン.zip` をダウンロードして、展開します。
2. `excellent.xlsm` を開き、Alt+F11 で VBE を開きます。「ファイル → ファイルのインポート」で、`src` フォルダーの4つの `.bas` を1つずつ取り込みます。
3. 下の「概要」の XML を、`挨拶.xml` のような名前で、UTF-8 で保存します。
4. `excellent.xlsm` の「ブックを作る」を押して、保存したファイルを選びます。同じフォルダーに `.xlsx` ができます。

マクロが止められたときなど、詳しくは[使い方](https://cat394.github.io/excellent/guide/getting-started)を見てください。

> [!WARNING]
> 「Source code」や、緑の「Code」ボタンの「Download ZIP」は使わないでください。マクロが文字化けします。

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

このファイルを選んでブックを作ると、`挨拶.xlsx` ができます。「挨拶」シートの A1 に「こんにちは」と入っています。

### 表

表は、`<sheet>` の中に `<table>` で書きます。`address` は、表の左上のセルです。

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

値を YAML に分けると、XML をテンプレートとして使い回せます。2つを同じフォルダーに保存し、「ブックを作る」では YAML のほうを選びます。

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

## ライセンス

[MIT](LICENSE)
