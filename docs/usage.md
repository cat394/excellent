# 使い方

excellent は、XML を読んで Excel のブックを作るマクロです。最初に1回だけ準備をすると、あとはファイルを選ぶだけで使えます。

## 準備する {#setup}

1. [最新のリリース](https://github.com/cat394/excellent/releases/latest)のページの下のほうにある、`excellent-バージョン.zip`（例: `excellent-6.0.0.zip`）をダウンロードします。

2. ZIP を右クリックして「プロパティ」を開きます。「全般」タブの下に「許可する」があれば、チェックを入れて「OK」を押します。先に許可しないと、Windows がマクロを止めることがあります。

3. ZIP を展開して、`excellent.xlsm` を開きます。「コンテンツの有効化」が出たら押します。

4. マクロを取り込みます。
   1. Alt+F11 を押して、VBE（マクロの編集画面）を開きます。
   2. 「ファイル → ファイルのインポート」で、`src` フォルダーの `Common.bas`、`XmlToBook.bas`、`YamlTemplate.bas`、`Main.bas` を1つずつ取り込みます。
   3. VBE を閉じて、`excellent.xlsm` を上書き保存します。

> [!WARNING] 注意
> 「Source code」や、緑の「Code」ボタンの「Download ZIP」は使わないでください。VBE で取り込むと文字化けする `.bas` が入っています。ZIP の代わりに `git clone` は使えます。

## ブックを作る {#create}

`excellent.xlsm` の「ブックを作る」を押して、XML か YAML のファイルを選びます。同じフォルダーに、同じ名前の `.xlsx` ができます。

**初めて使うときは、[学習コース](/courses/)へ進んでください。** 献立の表や買い物帖を作りながら、書き方を覚えます。初級・中級・上級と、グラフの4つのコースがあり、どれも9章です。

ボタンは3つあります。

| ボタン（マクロ） | すること |
|---|---|
| ブックを作る（`CreateBook`） | 選んだファイルから、ブックを作る |
| もう一度作る（`RebuildBook`、Ctrl+Shift+R） | 前に選んだファイルで、前に作ったブックを更新する |
| XMLを作る（`CreateXml`） | ブックは作らず、値を入れた後の XML を `名前.rendered.xml` に保存する |

うまくいかなかった所は、「ログ」シートに残ります。書き方の誤りがあると、ブックは作りません。値や見た目の誤りなら、ログに残して続けます。直し方は、[困ったとき](/troubleshooting)を参照してください。

## 直しながら試す {#rebuild}

ファイルを保存したら、Excel で Ctrl+Shift+R を押します。開いているブックが新しくなります。見ていたシートと表示位置は、そのままです。

- `excellent.xlsm` は、開いたままにしておきます。
- Excel を閉じると、前に選んだファイルを忘れます。最初の1回は、「ブックを作る」でファイルを選びます。
- ブックに手で入れたものは消えます。残したいときは、「ブックを作る」を使います。

## まとめて作る {#batch}

ファイルを選ぶ画面で、Ctrl や Shift を押しながらいくつも選ぶと、その数だけブックを作ります。

- 作れないものがあっても、残りを続けます。最後に、結果をまとめて知らせます。
- できたブックは、閉じた状態になります。
- ファイルの種類を「YAMLファイルだけ」にすると、テンプレートの XML をまちがえて選ばずに済みます。

## 新しいバージョンにする {#update}

VBE で古いモジュールを削除してから、新しい `.bas` を取り込み直します。自分で `.bas` を直したときも同じです。

変わったことは、[変更履歴](https://github.com/cat394/excellent/blob/main/CHANGELOG.md)を参照してください。

## VS Code で書く {#vscode}

[`editors/vscode`](https://github.com/cat394/excellent/tree/main/editors/vscode) の拡張機能を入れると、テンプレートの `{{ }}` に色が付きます。入れ方は、そのフォルダーの README にあります。

## すぐに試せる例 {#examples}

ダウンロードした ZIP の `examples` フォルダーに、できあがった例があります（[GitHub で見る](https://github.com/cat394/excellent/tree/main/examples)）。「ブックを作る」で、次のファイルを選びます。

| フォルダー | 選ぶファイル | できるもの |
|---|---|---|
| `beginner` | `今日の献立.xml` | 絵と時間の入った、1枚の献立。[初級](/courses/beginner/01-open)で作ります |
| `intermediate` | `今週の買い物.yaml` / `来週の買い物.yaml` | 同じテンプレートから作る、週ごとの買い物帖。[中級](/courses/intermediate/01-open)で作ります |
| `advanced` | `春の献立.yaml` | 料理の一覧、一週間の予定と、1品ずつの作り方。[上級](/courses/advanced/01-open)で作ります |
| `household` | `4月の家計.yaml` | 分類ごとの合計と、3つのグラフの入った家計簿。[グラフ](/courses/chart/01-open)で作ります |
| `basic` | `見積書.xml` | 表とロゴの画像がある、いちばん簡単な見積書 |
| `template` | `見積書_A社.yaml` / `見積書_B社.yaml` | 同じテンプレートに、会社ごとの値を入れた見積書 |
| `template` | `見積書_打ち間違い.yaml` | わざと間違えた値。ログの出かたを試せます |
| `component` | `report.yaml` | 同じ形の「売上」と「経費」の2つのシート |
| `chart` | `第1四半期.yaml` / `上期.yaml` | 表とグラフの入った業績報告書 |
| `chart` | `店舗別売上_上期.yaml` | 月が横に並ぶ表と、2つのグラフ |
| `gantt` | `予定表.yaml` | 担当者別と工程別の、2枚のガントチャート |
