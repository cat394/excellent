# 使い方

1. [最新のリリース](https://github.com/cat394/excellent/releases/latest)の `excellent-バージョン.zip`（例: `excellent-5.1.0.zip`）をダウンロードします。
2. ZIP を右クリックして「プロパティ」を開き、「全般」タブの下に「許可する」があれば、チェックを入れて「OK」を押します。その後で展開します（先に許可しないと、Windows がマクロを止めることがあります）。
3. `excellent.xlsm` を開きます。「コンテンツの有効化」が出たら押します。
4. マクロを取り込みます（最初の1回だけ）。
   1. Alt+F11 を押して、VBE（マクロの編集画面）を開きます。
   2. 「ファイル → ファイルのインポート」で、`src` フォルダーの `Common.bas`、`XmlToBook.bas`、`YamlTemplate.bas`、`Main.bas` を1つずつ取り込みます。
   3. VBE を閉じて、`excellent.xlsm` を上書き保存します。
5. ボタンを押して、XML か YAML のファイルを選びます。

**初めて使うときは、[初級のガイド](/guide/beginner/01-open)へ進んでください。** 絵の入った献立の表を、9つの短い章で作ります。その先に、買い物帖を作る[中級](/guide/intermediate/01-open)と、一週間の献立帖を作る[上級](/guide/advanced/01-open)があります。

| ボタン（マクロ） | すること |
|---|---|
| ブックを作る（`CreateBook`） | 選んだファイルと同じフォルダーに、同じ名前の `.xlsx` を作ります。いくつも選ぶと、まとめて作ります |
| もう一度作る（`RebuildBook`、Ctrl+Shift+R） | 前に選んだファイルを選び直さずに、前に作ったブックを更新します |
| XMLを作る（`CreateXml`） | ブックは作らず、値を埋め込んだXMLを `名前.rendered.xml` に保存します |

> [!NOTE]
> エラーや警告は「ログ」シートに残ります。書き方の誤りは中止し、値や見た目の誤りはログに残して続けます。直し方は[困ったとき](/guide/troubleshooting)にあります。

> [!TIP]
> 新しいバージョンにするときや `.bas` を直したときは、VBEで古いモジュールを削除してから取り込み直します。変わったことは[変更履歴](https://github.com/cat394/excellent/blob/main/CHANGELOG.md)にあります。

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
> VS Code を使うなら、[`editors/vscode`](https://github.com/cat394/excellent/tree/main/editors/vscode) の拡張機能で、テンプレートの `{{ }}` を色分けできます。入れ方は、そのフォルダーの README にあります。

## すぐに試せる例 {#examples}

ダウンロードした ZIP の `examples` フォルダーに、仕上がった帳票の例があります（[GitHub で見る](https://github.com/cat394/excellent/tree/main/examples)）。「ブックを作る」で、次のファイルを選びます。

| フォルダー | 選ぶファイル | できるもの |
|---|---|---|
| `beginner` | `今日の献立.xml` | 絵と時間の入った、1枚の献立。[初級](/guide/beginner/01-open)で作ります |
| `intermediate` | `今週の買い物.yaml` / `来週の買い物.yaml` | 同じテンプレートから作る、週ごとの買い物帖。[中級](/guide/intermediate/01-open)で作ります |
| `advanced` | `春の献立.yaml` | 料理の一覧、一週間の予定と、1品ずつの作り方。[上級](/guide/advanced/01-open)で作ります |
| `cafe` | `ねこのひるねカフェ.yaml` | カフェの写真入りメニュー、売上、シフト、利益、買い出しと、バイト1人ずつのシフト表。[はじめてのブック](/guide/01-first-book)で使います |
| `basic` | `見積書.xml` | 表とロゴの画像がある、いちばん簡単な見積書 |
| `template` | `見積書_A社.yaml` / `見積書_B社.yaml` | 同じテンプレートに、会社ごとの値を入れた見積書 |
| `template` | `見積書_打ち間違い.yaml` | わざと間違えた値。ログの出かたを試せます |
| `component` | `report.yaml` | 同じ形の「売上」と「経費」の2つのシート |
| `gantt` | `予定表.yaml` | 担当者別と工程別の、2枚のガントチャート |
