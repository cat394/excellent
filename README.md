# excellent

HTMLに似たXMLから、Excelのブック(.xlsx)を作るVBAです。YAMLの値をテンプレートに埋め込んで、同じ形の帳票を何枚も作れます。

**書き方の説明は、[ドキュメント](https://cat394.github.io/excellent/)にあります。** ・ [変更履歴](CHANGELOG.md)

---

## 使い方

1. [最新のリリース](https://github.com/cat394/excellent/releases/latest)の `excellent-バージョン.zip`（例: `excellent-5.1.0.zip`）をダウンロードします。
2. ZIP を右クリックして「プロパティ」を開き、「全般」タブの下に「許可する」があれば、チェックを入れて「OK」を押します。その後で展開します（先に許可しないと、Windows がマクロを止めることがあります）。
3. `excellent.xlsm` を開きます。「コンテンツの有効化」が出たら押します。
4. マクロを取り込みます（最初の1回だけ）。
   1. Alt+F11 を押して、VBE（マクロの編集画面）を開きます。
   2. 「ファイル → ファイルのインポート」で、`src` フォルダーの `Common.bas`、`XmlToBook.bas`、`YamlTemplate.bas`、`Main.bas` を1つずつ取り込みます。
   3. VBE を閉じて、`excellent.xlsm` を上書き保存します。
5. ボタンを押して、XML か YAML のファイルを選びます。すぐに試せる例は [`examples`](examples) にあります。

**初めて使うときは、[チュートリアル](https://cat394.github.io/excellent/guide/tutorial)へ進んでください。** 献立の表や買い物帖を作りながら、書き方を覚えます。初級・中級・上級の3つのコースがあり、どれも9章です。

| ボタン（マクロ） | すること |
|---|---|
| ブックを作る（`CreateBook`） | 選んだファイルと同じフォルダーに、同じ名前の `.xlsx` を作ります。いくつも選ぶと、まとめて作ります |
| もう一度作る（`RebuildBook`、Ctrl+Shift+R） | 前に選んだファイルを選び直さずに、前に作ったブックを更新します |
| XMLを作る（`CreateXml`） | ブックは作らず、値を埋め込んだXMLを `名前.rendered.xml` に保存します |

> [!NOTE]
> エラーや警告は「ログ」シートに残ります。書き方の誤りは中止し、値や見た目の誤りはログに残して続けます。直し方は[困ったとき](https://cat394.github.io/excellent/guide/troubleshooting)にあります。

> [!TIP]
> 新しいバージョンにするときや `.bas` を直したときは、VBEで古いモジュールを削除してから取り込み直します。変わったことは[変更履歴](CHANGELOG.md)にあります。

> [!TIP]
> **直しながら試すとき**: ファイルを保存したら、Excel で Ctrl+Shift+R を押すだけで、開いているブックが新しくなります（`excellent.xlsm` は開いたままにします）。見ていたシートと表示位置も、そのままです。ブックに手で入れたものは消えるので、残したいときは「ブックを作る」を使います。Excel を閉じると前のファイルを忘れるので、最初の1回はファイルを選びます。

> [!TIP]
> **まとめて作る**: ファイルを選ぶ画面で、Ctrl や Shift を押しながらいくつも選ぶと、その数だけブックを作ります。書き間違いなどで作れないものがあっても、残りを続けます。できたブックは閉じて、最後に結果をまとめて知らせます。<br>
> テンプレートの XML まで選ばないように、ファイルの種類を「YAMLファイルだけ」にしておくと便利です。

> [!WARNING]
> 当マクロをダウンロードして利用する際は[最新のリリース](https://github.com/cat394/excellent/releases/latest)から `excellent-バージョン.zip` をダウンロードするか、`git clone` を利用してください。<br>
> zipファイルはリンク先のページ下部にあります。<br>
> 「Source code」や、緑の「Code」ボタンの「Download ZIP」は使わないでください。VBEで取り込むと文字化けする `.bas` が含まれています。

> [!TIP]
> VS Code を使うなら、[`editors/vscode`](editors/vscode) の拡張機能で、テンプレートの `{{ }}` を色分けできます。入れ方は、そのフォルダーの README にあります。

---

## 例

```xml
<book>
  <sheet name="見積書">
    <head>
      <column address="A" width="14"/>    <!-- 列の幅(文字数)。0で非表示 -->
      <row address="1" height="24"/>      <!-- 行の高さ(ポイント) -->
      <freeze address="A2"/>              <!-- ウィンドウ枠の固定（1行目） -->
    </head>
    <cell address="A1" colspan="2" class="font-bold">御見積書</cell>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
    </table>
  </sheet>
</book>
```

この XML から、「見積書」シートのあるブックができます。YAML の値を埋め込むテンプレートや、共通の形を使い回すコンポーネントも書けます。

## ドキュメント

| ページ | 内容 |
|---|---|
| [チュートリアル](https://cat394.github.io/excellent/guide/tutorial) ・ [困ったとき](https://cat394.github.io/excellent/guide/troubleshooting) | 献立の表や買い物帖を作りながら覚える3つのコース、ログの見方と直し方 |
| [セルと表](https://cat394.github.io/excellent/xml/cells) ・ [シートの設定](https://cat394.github.io/excellent/xml/sheet) ・ [値の種類と見せ方](https://cat394.github.io/excellent/xml/type) ・ [リンク](https://cat394.github.io/excellent/xml/link) ・ [画像](https://cat394.github.io/excellent/xml/img) ・ [表の下に置く](https://cat394.github.io/excellent/xml/below) ・ [フィルター](https://cat394.github.io/excellent/xml/filter) | セルに入れるものと、置き方 |
| [クラス](https://cat394.github.io/excellent/xml/class) ・ [span](https://cat394.github.io/excellent/xml/span) ・ [クラスに名前を付ける](https://cat394.github.io/excellent/xml/alias) | 文字、背景、罫線、高さと幅、クラスの別名と変数 |
| [入力規則](https://cat394.github.io/excellent/xml/rule) ・ [条件付き書式](https://cat394.github.io/excellent/xml/condition) ・ [セルの名前](https://cat394.github.io/excellent/xml/name) ・ [印刷の設定](https://cat394.github.io/excellent/xml/print) ・ [ヘッダーとフッター](https://cat394.github.io/excellent/xml/header) | |
| [テンプレートとYAML](https://cat394.github.io/excellent/template/) ・ [YAML の書き方](https://cat394.github.io/excellent/template/yaml) ・ [値の宣言](https://cat394.github.io/excellent/template/param) | `{{ 名前 }}`、YAML の決まりと、書き間違いの見つけ方 |
| [each](https://cat394.github.io/excellent/template/each) ・ [if](https://cat394.github.io/excellent/template/if) ・ [const](https://cat394.github.io/excellent/template/const) ・ [式](https://cat394.github.io/excellent/template/expression) ・ [関数](https://cat394.github.io/excellent/functions/) | くり返し、切り替え、名前付け、計算と比較、日付のリスト（`dates`）、グループ分け（`group`） |
| [Excel の式](https://cat394.github.io/excellent/xml/formula) | `type="formula"`、くり返す行に入れる R1C1 形式 |
| [コンポーネント](https://cat394.github.io/excellent/components/) ・ [slot](https://cat394.github.io/excellent/components/slot) ・ [変えられる変数](https://cat394.github.io/excellent/components/default) ・ [パスの基準](https://cat394.github.io/excellent/components/paths) | 同じ形を別のファイルに分けて使い回す |
| [注意点](https://cat394.github.io/excellent/caveats) ・ [開発](https://cat394.github.io/excellent/development) ・ [謝辞](https://cat394.github.io/excellent/acknowledgements) | |

ドキュメントの元の Markdown は [`docs`](docs) にあります。
