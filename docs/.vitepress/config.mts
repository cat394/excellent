import { defineConfig } from 'vitepress'

// 日本語の文は単語の間にスペースがないので、ブラウザーの機能で単語に区切って検索する
// （検索の画面でも使うので、外の変数を使わずに、この関数の中だけで書く）
function tokenize(text: string): string[] {
  const segmenter = new Intl.Segmenter('ja', { granularity: 'word' })
  return [...segmenter.segment(text)].filter((s) => s.isWordLike).map((s) => s.segment)
}

export default defineConfig({
  lang: 'ja',
  title: 'excellent',
  description: 'HTMLに似たXMLから、Excelのブックを作るVBA',
  base: '/excellent/',
  cleanUrls: true,
  markdown: {
    // コードに色を付けない
    theme: 'none',
    // コードの行の最後に書いた `// [!code ++]` と `// [!code --]`（YAML では `#`）を取り除き、足す行と消す行の色を付ける
    // （VitePress の同じ機能は、色分けでコメントと分かった印だけに働くので、色を付けないコードでは使えない）
    codeTransformers: [
      {
        name: 'line-diff',
        preprocess(code) {
          const marks = code.split('\n').map((line) => line.match(/ (?:\/\/|#) \[!code (\+\+|--)\]$/)?.[1])
          Object.assign(this.meta, { marks })
          return code.replace(/ (?:\/\/|#) \[!code (\+\+|--)\]$/gm, '')
        },
        line(node, line) {
          const mark = (this.meta as { marks?: string[] }).marks?.[line - 1]
          if (mark) this.addClassToHast(node, ['diff', mark === '++' ? 'add' : 'remove'])
        }
      }
    ],
    // 文の中の `{{ 名前 }}` を Vue の埋め込みとして読ませない
    config(md) {
      const render = md.renderer.rules.code_inline!
      md.renderer.rules.code_inline = (...args) => render(...args).replace('<code', '<code v-pre')
    }
  },
  themeConfig: {
    nav: [
      { text: 'ガイド', link: '/guide/getting-started' },
      { text: '変更履歴', link: 'https://github.com/cat394/excellent/blob/main/CHANGELOG.md' },
      { text: 'ダウンロード', link: 'https://github.com/cat394/excellent/releases/latest' }
    ],
    sidebar: [
      {
        text: 'はじめに',
        items: [
          { text: '使い方', link: '/guide/getting-started' },
          { text: '困ったとき', link: '/guide/troubleshooting' }
        ]
      },
      {
        text: '初級：料理の表',
        items: [
          { text: '1. できあがりを見る', link: '/guide/beginner/01-open' },
          { text: '2. 題名を書く', link: '/guide/beginner/02-title' },
          { text: '3. 表を作る', link: '/guide/beginner/03-table' },
          { text: '4. 列の幅を決める', link: '/guide/beginner/04-width' },
          { text: '5. 絵を入れる', link: '/guide/beginner/05-picture' },
          { text: '6. 合計の時間を計算する', link: '/guide/beginner/06-total' },
          { text: '7. 題名と見出しに色を付ける', link: '/guide/beginner/07-color' },
          { text: '8. 線を引いて整える', link: '/guide/beginner/08-line' },
          { text: '9. 印刷する', link: '/guide/beginner/09-print' }
        ]
      },
      {
        text: '中級：買い物帖',
        items: [
          { text: '1. できあがりを見る', link: '/guide/intermediate/01-open' },
          { text: '2. もとになる表を用意する', link: '/guide/intermediate/02-base' },
          { text: '3. 値を YAML に分ける', link: '/guide/intermediate/03-yaml' },
          { text: '4. 買う物をくり返す', link: '/guide/intermediate/04-each' },
          { text: '5. 1行ずつ金額を計算する', link: '/guide/intermediate/05-formula' },
          { text: '6. 合計を出す', link: '/guide/intermediate/06-total' },
          { text: '7. 旬の物だけに印を付ける', link: '/guide/intermediate/07-if' },
          { text: '8. 買った物に線を引く', link: '/guide/intermediate/08-done' },
          { text: '9. 来週の買い物帖を作る', link: '/guide/intermediate/09-next' }
        ]
      },
      {
        text: '上級：一週間の献立帖',
        items: [
          { text: '1. できあがりを見る', link: '/guide/advanced/01-open' },
          { text: '2. もとになるブックを用意する', link: '/guide/advanced/02-base' },
          { text: '3. 色と見た目に名前を付ける', link: '/guide/advanced/03-style' },
          { text: '4. 一週間の日付を並べる', link: '/guide/advanced/04-dates' },
          { text: '5. 日ごとのおかずを入れる', link: '/guide/advanced/05-plan' },
          { text: '6. 題名を部品にする', link: '/guide/advanced/06-title' },
          { text: '7. シートの形を部品にする', link: '/guide/advanced/07-page' },
          { text: '8. 1品ずつの作り方を作る', link: '/guide/advanced/08-recipe' },
          { text: '9. 渡す値を決めておく', link: '/guide/advanced/09-param' }
        ]
      },
      {
        text: 'カフェ（前の版）',
        items: [
          { text: '1. カフェを開く', link: '/guide/01-first-book' },
          { text: '2. メニューを書く', link: '/guide/02-cafe-menu' },
          { text: '3. 写真と色を付ける', link: '/guide/03-cafe-menu-photo' },
          { text: '4. 売上を計算する', link: '/guide/04-cafe-sales' },
          { text: '5. シフトを組む', link: '/guide/05-cafe-shift' },
          { text: '6. 利益を見る', link: '/guide/06-cafe-profit' },
          { text: '7. 見た目をまとめる', link: '/guide/07-cafe-style' },
          { text: '8. 名前を付けて使い回す', link: '/guide/08-cafe-const' },
          { text: '9. くり返す', link: '/guide/09-cafe-each' },
          { text: '10. 条件で変える', link: '/guide/10-cafe-if' },
          { text: '11. 値を YAML に分ける', link: '/guide/11-cafe-yaml' },
          { text: '12. 2号店を開く', link: '/guide/12-cafe-second' },
          { text: '13. 日付を並べる', link: '/guide/13-cafe-dates' },
          { text: '14. 買い出しに行く', link: '/guide/14-cafe-shopping' },
          { text: '15. 題名を部品にする', link: '/guide/15-cafe-title' },
          { text: '16. シートの形をそろえる', link: '/guide/16-cafe-sheet' },
          { text: '17. 1人ずつのシフト表', link: '/guide/17-cafe-staff' },
          { text: '18. 渡す値を決めておく', link: '/guide/18-cafe-param' }
        ]
      },
      {
        text: 'XMLの書き方',
        items: [
          { text: 'セルと表', link: '/xml/cells' },
          { text: 'クラス', link: '/xml/class' },
          { text: '入力規則', link: '/xml/rule' },
          { text: '条件付き書式', link: '/xml/condition' },
          { text: 'セルの名前', link: '/xml/name' },
          { text: '印刷の設定', link: '/xml/print' }
        ]
      },
      {
        text: 'テンプレート',
        items: [
          { text: 'テンプレートとYAML', link: '/template/' },
          { text: '値の宣言', link: '/template/param' },
          { text: 'コンポーネント', link: '/components' }
        ]
      },
      {
        text: 'そのほか',
        items: [
          { text: '注意点', link: '/caveats' },
          { text: '開発', link: '/development' },
          { text: '謝辞', link: '/acknowledgements' }
        ]
      }
    ],
    socialLinks: [{ icon: 'github', link: 'https://github.com/cat394/excellent' }],
    search: {
      provider: 'local',
      options: {
        miniSearch: {
          options: { tokenize },
          searchOptions: { tokenize, combineWith: 'AND' }
        },
        translations: {
          button: { buttonText: '検索', buttonAriaLabel: '検索' },
          modal: {
            noResultsText: '見つかりませんでした',
            resetButtonTitle: '消す',
            footer: { selectText: '選ぶ', navigateText: '移る', closeText: '閉じる' }
          }
        }
      }
    },
    outline: { level: [2, 3], label: 'このページの見出し' },
    docFooter: { prev: '前のページ', next: '次のページ' },
    darkModeSwitchLabel: '表示の色',
    sidebarMenuLabel: 'ページ',
    returnToTopLabel: '一番上へ',
    langMenuLabel: '言語'
  }
})
