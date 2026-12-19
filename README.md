# excellent

HTMLに似たXMLから、Excelのブック(.xlsx)を作るVBAです。

## 使い方

1. マクロ有効ブック(.xlsm)を用意し、VBE(Alt+F11)の「ファイル → ファイルのインポート」で `src/XmlToBook.bas` を取り込みます。
2. マクロ `CreateBook` を実行し、XMLファイルを選びます。
3. 終わるとメッセージが出ます。エラーや警告は、マクロを入れたブックの「ログ」シートに記録されます（シートがなければ自動で作ります）。

サンプルは `samples/sample.xml` です。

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

## 注意点

- XMLなので、`&nbsp;` などのHTMLの文字参照は使えません（`&#160;` と書きます）。`<br>` は `<br/>` と書きます。構文エラーのときは、よくある原因をログにヒントとして出します。
- Shift_JISで保存したファイルは、1行目に `<?xml version="1.0" encoding="Shift_JIS"?>` と書いてください。
- 保存先に同じ名前のファイルがあるときは、上書きするか確認します。同じ名前のブックを開いているときは中止します。
- 保存に失敗したときは、作成したブックを開いたままにします。
