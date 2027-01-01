# リファレンス

タグ、属性、テンプレートの書き方を、1つずつ調べるページです。

## タグ

### ブックとシート

ブックとシートを作ります。列の幅、行の高さ、ウィンドウ枠の固定も決めます。

[`<book>`](/tags/book)、[`<head>`](/tags/head)、[`<sheet>`](/tags/sheet)、[`<column>`](/tags/column)、[`<row>`](/tags/row)、[`<freeze>`](/tags/freeze)

### セルと表

セルと表に、文字、数、画像を入れます。セルを指す吹き出しも置きます。

[`<cell>`](/tags/cell)、[`<table>`](/tags/table)、[`<tr>`](/tags/tr)、[`<th>`](/tags/th)、[`<td>`](/tags/td)、[`<span>`](/tags/span)、[`<br>`](/tags/br)、[`<img>`](/tags/img)、[`<callout>`](/tags/callout)

### 見た目と規則

クラスと変数に名前を付けます。入力規則と、条件付き書式も作ります。

[`<class>`](/tags/class)、[`<var>`](/tags/var)、[`<rule>`](/tags/rule)、[`<option>`](/tags/option)、[`<condition>`](/tags/condition)、[`<highlight>`](/tags/highlight)

### グラフ

表から、棒、折れ線、円のグラフを作ります。

[`<chart>`](/tags/chart)、[`<bar>`](/tags/bar)、[`<line>`](/tags/line)、[`<pie>`](/tags/pie)、[`<label>`](/tags/label)、[`<axis>`](/tags/axis)、[`<title>`](/tags/title)、[`<legend>`](/tags/legend)

### 印刷設定

用紙、余白、ヘッダーとフッターを決めます。

[`<print>`](/tags/print)、[`<header>`](/tags/header)、[`<footer>`](/tags/footer)、[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right)、[`<pagenumber>`](/tags/pagenumber)、[`<pagecount>`](/tags/pagecount)、[`<printdate>`](/tags/printdate)、[`<printtime>`](/tags/printtime)、[`<filename>`](/tags/filename)、[`<filepath>`](/tags/filepath)、[`<sheetname>`](/tags/sheetname)

### コンポーネント

同じ形のシートや行を、別のファイルに分けて使い回します。

[`<component>`](/tags/component)、[`<slot>`](/tags/slot)

## 共通の属性

いくつかのタグに書ける属性です。1つのタグだけの属性は、そのタグのページを参照してください。

[値の種類](/attributes/values)、[`address`](/attributes/address)、[`class`](/attributes/class)、[`type`](/attributes/type)、[`format`](/attributes/format)、[`formula-r1c1`](/attributes/formula-r1c1)、[`colspan`](/attributes/colspan)、[`rowspan`](/attributes/rowspan)、[`name`](/attributes/name)、[`link`](/attributes/link)、[`src`](/attributes/src)

## テンプレート

`{{ }}` で、YAML の値を XML に入れたり、コンポーネントを読み込んだりします。

- 式：値や計算の結果を出す。[式](/template/expression)、[三項演算子](/template/ternary)
- 宣言：これから使う名前を、excellent に伝えておく。[`const`](/template/const)、[`param`](/template/param)、[`import`](/template/import)
- ブロック：囲んだ中身を、出すか決めたり、くり返したりする。`{{/if}}` や `{{/each}}` で閉じる。[`#if`](/template/if)、[`#each`](/template/each)
- 値を書くファイル：[YAMLファイル](/template/yaml)

## 関数

テンプレートの式の中で使います。

[`dates`](/functions/dates)、[`group`](/functions/group)

## そのほか

[スコープ](/scope)、[注意点](/caveats)、[開発](/development)、[開発備忘録](/notes/)、[謝辞](/acknowledgements)
