# excellent

HTMLに似たXMLから、Excelのブック(.xlsx)を作るVBAです。YAMLの値をテンプレートに埋め込んで、同じ形の帳票を何枚も作れます。

**書き方の説明は、[ドキュメント](https://cat394.github.io/excellent/)にあります。** ・ [変更履歴](CHANGELOG.md)

---

## 使い方

1. [最新のリリース](https://github.com/cat394/excellent/releases/latest)の `excellent-バージョン.zip`（例: `excellent-5.1.0.zip`）をダウンロードして展開し、`excellent.xlsm` を開いてマクロを有効にします。
2. VBE(Alt+F11)の「ファイル → ファイルのインポート」で、`src` の4つの `.bas`（`Common`、`XmlToBook`、`YamlTemplate`、`Main`）を取り込み、上書き保存します。
3. ボタンを押して、XMLかYAMLのファイルを選びます。すぐに試せる例は [`examples`](examples) にあります。

| ボタン（マクロ） | すること |
|---|---|
| ブックを作る（`CreateBook`） | 選んだファイルと同じフォルダーに、同じ名前の `.xlsx` を作ります。いくつも選ぶと、まとめて作ります |
| もう一度作る（`RebuildBook`、Ctrl+Shift+R） | 前に選んだファイルを選び直さずに、前に作ったブックを更新します |
| XMLを作る（`CreateXml`） | ブックは作らず、値を埋め込んだXMLを `名前.rendered.xml` に保存します |

> [!NOTE]
> エラーや警告は「ログ」シートに残ります。書き方の誤りは中止し、値や見た目の誤りはログに残して続けます。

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
    <cell address="A1" colspan="3" class="font-bold">御見積書</cell>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
    </table>
    <img address="E1" src="logo.png" width="3"/>
  </sheet>
</book>
```

この XML から、「見積書」シートのあるブックができます。YAML の値を埋め込むテンプレートや、共通の形を使い回すコンポーネントも書けます。

## ドキュメント

| ページ | 内容 |
|---|---|
| [XMLの書き方](https://cat394.github.io/excellent/xml/cells) | シート、セル、表、画像 |
| [クラス](https://cat394.github.io/excellent/xml/class) | 文字、背景、罫線、高さと幅、クラスの別名と変数 |
| [入力規則](https://cat394.github.io/excellent/xml/rule) ・ [条件付き書式](https://cat394.github.io/excellent/xml/condition) ・ [セルの名前](https://cat394.github.io/excellent/xml/name) ・ [印刷の設定](https://cat394.github.io/excellent/xml/print) | |
| [テンプレートとYAML](https://cat394.github.io/excellent/template/) ・ [値の宣言](https://cat394.github.io/excellent/template/param) | `{{ 名前 }}`、`{{#each}}`、`{{#if}}`、式 |
| [コンポーネント](https://cat394.github.io/excellent/components) | import、slot |
| [注意点](https://cat394.github.io/excellent/caveats) ・ [開発](https://cat394.github.io/excellent/development) ・ [謝辞](https://cat394.github.io/excellent/acknowledgements) | |

ドキュメントの元の Markdown は [`docs`](docs) にあります。
