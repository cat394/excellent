# excellent

HTMLに似たXMLから、Excelのブック(.xlsx)を作るVBAです。

## 使い方

1. マクロ有効ブック(.xlsm)を用意し、VBE(Alt+F11)の「ファイル → ファイルのインポート」で `src/XmlToBook.bas`、`src/YamlTemplate.bas`、`src/Component.bas` の3つを取り込みます。
2. マクロ `CreateBook` を実行し、XMLファイルかYAMLファイルを選びます。
3. 終わるとメッセージが出ます。エラーや警告は、マクロを入れたブックの「ログ」シートに記録されます（シートがなければ自動で作ります）。

サンプルは `samples/sample.xml`（XMLを直接書く例）、`samples/estimate_a.yaml`（テンプレートにYAMLの値を埋め込む例）、`samples/fruits.yaml`（コンポーネントを使う例）です。

> `.bas` はShift_JIS(CP932)・CRLFでないとVBEで文字化けします。リポジトリにはUTF-8で保存し、`.gitattributes` の設定でチェックアウト時に変換しています。GitHubの「Download ZIP」では変換されないので、`git clone` で取得してください。
>
> VS Codeでは、リポジトリの `.vscode/settings.json` により `.bas` / `.cls` をShift_JISで開くので文字化けしません。ほかのエディタでは、文字コードをShift_JISにして開いてください。

## XMLの書き方

```xml
<?xml version="1.0" encoding="UTF-8"?>
<workbook path="sample.xlsx">
  <sheet name="見積書">
    <head>
      <column address="A" width="120"/>   <!-- 列幅(ピクセル)。0で非表示 -->
      <row address="1" height="32"/>      <!-- 行の高さ(ピクセル) -->
    </head>
    <cell address="A1" class="font-bold">タイトル</cell>
    <table address="A3">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number">1200</td></tr>
    </table>
    <img address="E1" src="logo.png" width="100"/>
  </sheet>
</workbook>
```

| タグ | 属性 | 説明 |
|---|---|---|
| `<workbook>` | `path`(必須) | 保存先。相対パスはXMLファイルのフォルダーが基準。拡張子を省くと `.xlsx` を付けます |
| `<sheet>` | `name`(必須) | シート名。使えない文字・31文字超え・重複などがあると「シート名が不正です」と表示し、ブックを作らずに中止します |
| `<head><column>` | `address`, `width` | 列幅をピクセルで指定 |
| `<head><row>` | `address`, `height` | 行の高さをピクセルで指定 |
| `<cell>` | `address`, `type`, `class` | 1つのセル。`<br/>` で改行 |
| `<table>` | `address`, `class` | 左上のセルから表を書き込みます。中には `<tr>` を直接書きます（`<thead>` / `<tbody>` は使えません） |
| `<tr>` | `class` | 行 |
| `<th>` / `<td>` | `type`, `class` | セル |
| `<img>` | `address`, `src`(必須), `width`, `height` | 画像。`src` はXMLファイルのフォルダーが基準。幅か高さの片方だけなら縦横比を保ちます |

### type属性

| 値 | 書き込み方 |
|---|---|
| なし | Excelの自動判定。ただし `=` で始まる文字列は数式にせず、文字列として書き込みます |
| `text` | 文字列（`00123` などをそのまま残す） |
| `number` | 数値。読めないときは文字列で書き込み、ログに残します |
| `date` | 日付。読めないときは文字列で書き込み、ログに残します |
| `formula` | 数式。関数名と区切り文字は英語版の書き方（例: `=SUM(A1:A3)`） |

### class属性

| クラス | 効果 |
|---|---|
| `font-bold` | 太字 |
| `text-center` | 中央ぞろえ |
| `whitespace-normal` | 折り返して全体を表示 |
| `border` | 格子の罫線 |
| `bg-[#DDEBF7]` | 背景色 |
| `text-[#1F4E79]` | 文字の色 |

表のスタイルは「表全体 → 行 → セル」の順に適用され、内側の指定が優先されます。

## テンプレートとYAML

同じ形の帳票をデータだけ変えて何枚も作るときは、XMLをテンプレートにして、データをYAMLに書きます。`CreateBook` でYAMLファイルを選ぶと、`template` で指定したテンプレートに値を埋め込んでからブックを作ります。

```yaml
# estimate_a.yaml
template: estimate.xml
file: 見積書_A社
customer: 株式会社A
items:
  - name: 部品A
    price: 1200
  - name: 部品B
    price: 800
```

```xml
<!-- estimate.xml -->
<workbook path="{{file}}.xlsx">
  <sheet name="見積書">
    <cell address="A1">{{customer}} 御中</cell>
    <table address="A3">
      <tr><th>品名</th><th>単価</th></tr>
      {{#items}}
      <tr><td>{{.name}}</td><td type="number">{{.price}}</td></tr>
      {{/items}}
    </table>
  </sheet>
</workbook>
```

### 書ける内容

| YAML | 説明 |
|---|---|
| `キー: 値` | 1つの値 |
| `キー:` の下に `- キー: 値` | リスト（表の行など）。項目の2つ目以降のキーは、`-` の後ろの位置にそろえて字下げします |
| `# …` | コメント |
| `"…"` / `'…'` | 値に `: ` や ` #` を含めるときは引用符で囲みます |

値はすべて文字列として扱います。数値や日付として書き込むときは、テンプレート側で `type` 属性を付けます。2段以上の入れ子、複数行の値（`|`）、`[a, b]` の形などは使えません。

| テンプレート | 説明 |
|---|---|
| `{{キー}}` | 一番上の値を入れます。`{{#…}}` の中に書いても一番上の値です。`&` や `<` は自動でエスケープします |
| `{{#キー}}…{{/キー}}` | リストなら件数だけ繰り返します。リストでない値なら、空でないときだけ中身を出力します |
| `{{.キー}}` | `{{#…}}` の中で、繰り返し中の項目の値を入れます |
| `{{#キー, 名前}}…{{/キー}}` | 繰り返しの番号（0から）を、中で `{{名前}}` として使えます。中では、一番上の同じ名前の値より優先されます |

- `{{ #items, index }}` のように、`{{` `}}` の内側にはスペースを入れられます。
- `{{#…}}` の中に、別の `{{#…}}` は書けません。
- 一番上の値とリストの項目に同じキーがあっても、`{{name}}` と `{{.name}}` で書き分けられます。
- YAMLにないキーは空にして、ログに残します。
- テンプレートの場所はYAMLファイルのフォルダーが基準です。`<workbook path>` もYAMLファイルのフォルダーが基準で、`<img src>` はテンプレートのフォルダーが基準です。
- YAMLとテンプレートはUTF-8で保存してください。
- 構文エラーの行番号は、値を埋め込んだ後のものです。ログの「詳細」に出るエラー行の内容で場所を探してください。
- 繰り返しの中では行番号が決まらないので、同じ行のセルを使う式は `=INDEX(B:B,ROW())*INDEX(C:C,ROW())` のように書きます（`samples/estimate.xml` を参照）。

## コンポーネント

よく使う見た目を部品にして、自分で名前を付けたタグとして使えます。`<workbook>` の直下の `<head>` で、名前とファイルを登録します。

```xml
<!-- fruits.xml -->
<workbook path="fruits.xlsx">
    <head>
        <component name="my-table" src="./components/custom-table.xml" />
        <component name="my-table-header" src="./components/custom-table-header.xml" />
    </head>
    <sheet name="hello">
        <my-table address="B4">
            <tr>
                <my-table-header>Name</my-table-header>
            </tr>
        </my-table>
    </sheet>
</workbook>
```

```xml
<!-- components/custom-table.xml -->
<table class="border"><slot/></table>

<!-- components/custom-table-header.xml -->
<th class="font-bold bg-[#DDEBF7]"><slot/></th>
```

置き換えた結果は次のとおりです。

```xml
<table class="border" address="B4">
    <tr>
        <th class="font-bold bg-[#DDEBF7]">Name</th>
    </tr>
</table>
```

- 使う側のタグの中身は、コンポーネントの `<slot/>` の位置に入ります。
- 使う側の属性は、コンポーネントの一番外側のタグに付きます。同じ名前の属性は使う側の値で上書きし、`class` だけは後ろに足します（後ろのクラスが優先されます）。
- コンポーネントファイルの一番外側のタグは1つにしてください。中で、ほかの登録済みコンポーネントを使うこともできます。
- コンポーネントの名前は、英字で始まる英数字と `-` `_` です。`table` など元からあるタグの名前は使えません。
- `src` はテンプレート(XML)のフォルダーが基準です。コンポーネントファイルもUTF-8で保存してください。
- YAMLの値はコンポーネントファイルの中には埋め込まれません。使う側のタグの中身として渡します（例: `<my-table-body>{{ .name }}</my-table-body>`）。

## 注意点

- XMLなので、`&nbsp;` などのHTMLの文字参照は使えません（`&#160;` と書きます）。`<br>` は `<br/>` と書きます。構文エラーのときは、よくある原因をログにヒントとして出します。
- Shift_JISで保存したファイルは、1行目に `<?xml version="1.0" encoding="Shift_JIS"?>` と書いてください。
- 保存先に同じ名前のファイルがあるときは、上書きするか確認します。同じ名前のブックを開いているときは中止します。
- 保存に失敗したときは、作成したブックを開いたままにします。
