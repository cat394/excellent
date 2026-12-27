# 使い方

1. [最新のリリース](https://github.com/cat394/excellent/releases/latest)の `excellent-バージョン.zip`（例: `excellent-5.1.0.zip`）をダウンロードして展開し、`excellent.xlsm` を開いてマクロを有効にします。
2. VBE(Alt+F11)の「ファイル → ファイルのインポート」で、`src` の4つの `.bas`（`Common`、`XmlToBook`、`YamlTemplate`、`Main`）を取り込み、上書き保存します。
3. ボタンを押して、XMLかYAMLのファイルを選びます。すぐに試せる例は [`examples`](https://github.com/cat394/excellent/tree/main/examples) にあります。

| ボタン（マクロ） | すること |
|---|---|
| ブックを作る（`CreateBook`） | 選んだファイルと同じフォルダーに、同じ名前の `.xlsx` を作ります。いくつも選ぶと、まとめて作ります |
| もう一度作る（`RebuildBook`、Ctrl+Shift+R） | 前に選んだファイルを選び直さずに、前に作ったブックを更新します |
| XMLを作る（`CreateXml`） | ブックは作らず、値を埋め込んだXMLを `名前.rendered.xml` に保存します |

> [!NOTE]
> エラーや警告は「ログ」シートに残ります。書き方の誤りは中止し、値や見た目の誤りはログに残して続けます。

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
