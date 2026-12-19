# excellent

HTMLに似たXMLから、Excelのブック(.xlsx)を作るVBAです。YAMLの値をテンプレートに埋め込んで、同じ形の帳票を何枚も作れます。

## 使い方

1. `excellent.xlsm` を開き、マクロを有効にします。
2. VBE(Alt+F11)の「ファイル → ファイルのインポート」で `src/XmlToBook.bas` と `src/YamlTemplate.bas` を取り込み、上書き保存します。
3. ボタンを押して、XMLかYAMLのファイルを選びます。

| ボタン（マクロ） | すること |
|---|---|
| ブックを作る（`CreateBook`） | 選んだファイルと同じフォルダーに、同じ名前の `.xlsx` を作ります |
| XMLを作る（`CreateXml`） | ブックは作らず、値を埋め込んだXMLを `名前.rendered.xml` に保存します |

- エラーや警告は「ログ」シートに残ります。書き方の誤りは中止し、値や見た目の誤りはログに残して続けます。
- `.bas` を直したときは、古いモジュールを削除してから取り込み直します。
- `.bas` はリポジトリではUTF-8で、`git clone` するとShift_JIS(CP932)になります。「Download ZIP」では変換されないので、`git clone` で取得してください。

## XMLの書き方

```xml
<book>
  <sheet name="見積書">
    <head>
      <column address="A" width="120"/>   <!-- 列幅(ピクセル)。0で非表示 -->
      <row address="1" height="32"/>      <!-- 行の高さ(ピクセル) -->
      <freeze address="A2"/>              <!-- ウィンドウ枠の固定（1行目） -->
    </head>
    <cell address="A1" colspan="3" class="font-bold">御見積書</cell>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
    </table>
    <img address="E1" src="logo.png" width="100"/>
  </sheet>
</book>
```

| タグ | 属性 | 説明 |
|---|---|---|
| `<sheet>` | `name`(必須) | シート |
| `<head><column>` / `<row>` | `address`, `width` / `height` | 列幅・行の高さ（ピクセル） |
| `<head><freeze>` | `address` | そのセルより上と左を固定 |
| `<cell>` | `address`, `colspan`, `rowspan`, `type`, `format`, `class` | 1つのセル。`<br/>` で改行 |
| `<table>` / `<tr>` | `address` / `class` | 表。中に `<tr>` を直接書きます |
| `<th>` / `<td>` | `colspan`, `rowspan`, `type`, `format`, `class` | 表のセル |
| `<a>` | `href`(必須) | セルの中に書くリンク（URL、`mailto:`、`#'シート名'!A1`） |
| `<img>` | `address`, `src`(必須), `width`, `height` | 画像。片方だけ書くと縦横比を保ちます |

**結合**は HTML と同じく `colspan` と `rowspan` で書きます。表の中では、広がった分だけ後ろのセルがずれます。結合せずに範囲へ罫線を付けるときは、空のセルの表（`<tr><td/><td/></tr>`）を使います。

**type**: なし（自動。`=` で始まっても文字列）、`text`、`number`、`date`、`formula`（英語版の書き方 `=SUM(A1:A3)`）

**format**: Excelの「ユーザー定義」の表示形式（`#,##0`、`0.0%`、`yyyy年m月d日`）。`"` を含むときは `format='#,##0"円"'` と書きます。

### class

| クラス | 効果 |
|---|---|
| `font-bold` | 太字 |
| `text-left` / `text-center` / `text-right` | 横の位置 |
| `align-top` / `align-middle` / `align-bottom` | 縦の位置 |
| `wrap` | 折り返して全体を表示 |
| `bg-[#DDEBF7]` / `text-[#1F4E79]` | 背景色 / 文字の色 |
| `text-[14px]` | 文字の大きさ（16px は 12ポイント） |
| `border` / `border-outer` | 格子 / 外枠だけ |
| `border-t` / `-b` / `-l` / `-r` | 上・下・左・右だけ |
| `border-2` / `border-4` | 中くらい / 太い線 |
| `border-dashed` / `-dotted` / `-double` | 破線・点線・二重線 |
| `border-[#C00000]` / `border-0` | 線の色 / 線を消す |

- 表では「表 → 行 → セル」の順に付け、内側が優先です。
- 罫線は書いた順に付けます。太さ・種類・色は、直前の位置（`border`、`border-t` など）に付きます。`class="border border-outer border-2"` は、細い格子を引いて外枠だけを太くします。

### クラスの別名（class）と変数（var）

`<book>` の `<head>` に書くと、全体で使えます。

```xml
<book>
  <head>
    <var name="--brand" value="#1F4E79" />
    <class name="t-head" value="font-bold bg-[#DDEBF7] border border-[--brand]" />
    <class name="color-red" value="text-[#C00000]" />
  </head>
  …
  <th class="t-head">品名</th>
  <td class="color-{{ item.color }}">…</td>   <!-- 値から別名を作る -->
```

- `<class>` はクラスの組み合わせに名前を付けます。`class="t-head border"` のように並べると、後ろが優先です。
- `<var>` の名前は `--` で始めます。`bg-[…]`、`text-[…]`、`border-[…]` の中で `[--名前]` と書いて使います。
- 定義していない名前を使ったときは、ログに残します。

## テンプレートとYAML

YAMLの `template` に書いたXMLに、値を埋め込んでからブックにします。ブックの名前はYAMLと同じになります（`見積書_A社.yaml` → `見積書_A社.xlsx`）。

```yaml
template: 見積書.xml
customer: 株式会社A
items:
  - name: 部品A
    price: 1200
  - name: 部品B
    price: 800
```

```xml
<book>
  <head>
    <param name="customer" />
    <param name="note" value="" />
    <param name="items" type="list">
      <param name="name" />
      <param name="price" type="number" />
    </param>
  </head>
  <sheet name="見積書">
    <cell address="A1">{{ customer }} 御中</cell>
    <table address="A3">
      {{#each items as item, i}}
      <tr><td type="number">{{ i + 1 }}</td><td>{{ item.name }}</td><td type="number">{{ item.price }}</td></tr>
      {{/each}}
    </table>
    {{#if note}}<cell address="A10">備考: {{ note }}</cell>{{/if}}
  </sheet>
</book>
```

| 書き方 | 説明 |
|---|---|
| `{{名前}}` / `{{名前.キー}}` | 値を入れます（`&` や `<` はエスケープします） |
| `{{リスト.length}}` | リストの件数 |
| `{{#each リスト as 名前, 番号}}…{{/each}}` | リストの件数だけ繰り返します。`, 番号`（0から）は省略できます |
| `{{#if 式}}…{{:else if 式}}…{{:else}}…{{/if}}` | 最初に合ったところだけを出します。`:else if` と `:else` は省略できます |
| `{{式}}` | 計算した値を入れます |

- `{{#if}}` は、値がない・空・空のリスト・`false`・`no` のときに成り立ちません（`0` は成り立ちます）。
- YAMLに書けるのは `キー: 値`、その下に `- キー: 値` を並べたリスト、`# コメント`、`"…"` か `'…'` で囲んだ値だけです。値は文字列として読むので、数値にしたいセルには `type="number"` を付けます。
- `<!-- -->` のコメントは、埋め込む前に取り除きます。

### 式

| 書き方 | 説明 |
|---|---|
| `+` `-` `*` `/` `%` `( )` | 計算（`%` は余り。`i % 2 == 0` で偶数） |
| `==` `!=` `>` `>=` | 比べる。「小さい」は左右を入れ替えて書きます（`500 > price`。`&lt;` も使えます） |
| `123` / `"文字"` / `'文字'` / `名前` | 値 |

- 数字でない値の計算と、0で割ったときは空にして、ログに残します。
- 名前にハイフンは使えません（`unit-price` ではなく `unit_price`）。
- ブックで値を直したら計算も変わるようにしたいときは、Excelの式（`type="formula"`）で書きます。

### 値の宣言（param）

`<head>` の `<param>` に、YAMLに書く値を並べます。YAMLと合わないとき（値がない、`<param>` にないキー、`type` に合わない値）はログに残します。

| 属性 | 説明 |
|---|---|
| `name`(必須) | YAMLのキー |
| `type` | `string`（省略時）/ `number` / `date` / `boolean` / `list` |
| `value` | 省略したときの値。書くとYAMLで省略できます |

## コンポーネント（import）

シートや行を別のファイルに分け、タグとして使えます。

```xml
<!-- report.xml -->
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
  </head>
  <price-sheet title="売上" items="{{ sales_items }}" />
  <price-sheet title="経費" items="{{ cost_items }}" note="税込" />
</book>
```

```xml
<!-- components/price-sheet.xml -->
<component>
  <head>
    <param name="title" />
    <param name="note" value="" />
    <param name="items" type="list" />
    <class name="t-head" value="font-bold bg-[#FCE4D6]" />   <!-- このコンポーネントの中だけ -->
  </head>
  <sheet name="{{ title }}">
    …
  </sheet>
</component>
```

- `name` にはハイフンを入れます。属性には文字か `{{ 名前 }}` だけを書きます（リストも渡せます。式や、文字と混ぜた書き方は使えません）。
- 中で使えるのは、属性で渡した値だけです。コンポーネントの中で、さらにコンポーネントも使えます。
- コンポーネントの `<head>` の `<class>` と `<var>` は、そのコンポーネントの中だけで使え、`<book>` の同じ名前より優先されます。中で使ったコンポーネントには届きません。

## 開発

### テスト

開発用の `excellent-dev.xlsm` に、`src` の4つの `.bas`（`XmlToBook`、`YamlTemplate`、`TestRunner`、`UnitTests`）を取り込みます。「テストを実行」（`RunTests`）を押すと、テストフォルダーのテストと単体テストを実行し、「テスト」シートに結果を並べます。

テストフォルダーは「メニュー」シートの「テストフォルダー」に書きます。空なら、ブックと同じフォルダーの `test` を使います。ほかのプロジェクトのテストも実行できます。

テストフォルダーの下の1つのフォルダーが1つのテストです。フォルダーと同じ名前のファイルで、するテストを決めます。

| ファイル | 確かめること |
|---|---|
| `名前.yaml` と `名前.expected.xml` | 埋め込んだXMLが同じか（`名前.rendered.xml` にも保存） |
| `名前.yaml` と `名前.expected.txt` | ログに出た問題が同じ順で出るか |
| `名前.xml` だけ | ブックを作れるか。見た目は、開いた `名前.xlsx` で見比べます |

単体テストは `src/UnitTests.bas` に1行に1つずつ書きます。

```vb
CheckRender "掛け算を先に計算する", "{{ 1 + 2 * 3 }}", "", "7"
CheckRenderProblem "0で割ると空にする", "{{ 1 / 0 }}", "", "", "0で割ろう"
CheckRenderError "最後に値がないとエラー", "{{ 1 + }}", "", "最後に値が足りません"
CheckEqual "#FF0000 は赤", XmlToBook.ConvertColor("[#FF0000]"), RGB(255, 0, 0)
```

ほかのモジュールの関数を直接確かめるときは、その関数を `Public` にします。

## 注意点

- XMLとYAMLはUTF-8で保存します。
- `&nbsp;` と `<br>` はそのまま使えます。そのほかの文字参照は `&#169;` のように番号で書きます。
- `src`（画像、テンプレート、コンポーネント）は、それを書いたファイルのフォルダーが基準です。画像だけは、一番上のテンプレートのフォルダーが基準です。
- 同じ名前のファイルがあるときは、上書きするか確認します。同じ名前のブックを開いているときは中止します。
