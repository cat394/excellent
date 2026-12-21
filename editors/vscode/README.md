# excellent template（VS Code の拡張機能）

excellent のテンプレート（`.xml`）に書いた `{{ }}` を色分けします。

- `{{ 名前 }}`、`{{#each … as …}}`、`{{#if …}}`、`{{:else if …}}`、`{{:else}}`、`{{/each}}`、`{{/if}}`
- 式の中の `and` / `or`、比べる記号と計算の記号、`'文字'` / `"文字"`、数値

XML の色分け、タグの折りたたみ、XML の拡張機能（閉じ忘れの指摘など）は、そのまま使えます。`<!-- -->` の中の `{{ }}` は色分けしません。

すべての `.xml` のファイルに効くので、excellent のファイルでない XML でも `{{ }}` に色が付きます。

## 入れ方

1. このフォルダーで `.vsix` を作ります（Node.js が必要です）。

   ```bash
   npx @vscode/vsce package --skip-license
   ```

2. VS Code の「拡張機能」の画面で、右上の「…」→「VSIX からのインストール…」を選び、できた `excellent-template-バージョン.vsix` を選びます。
