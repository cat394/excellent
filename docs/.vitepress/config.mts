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
    // コードの行の最後に書いた `// [!code ++]` と `// [!code --]` を取り除き、足す行と消す行の色を付ける
    // （VitePress の同じ機能は印がコメントのときだけ働くので、コメントに `--` を書けない XML では使えない）
    codeTransformers: [
      {
        name: 'xml-diff',
        preprocess(code) {
          const marks = code.split('\n').map((line) => line.match(/ \/\/ \[!code (\+\+|--)\]$/)?.[1])
          Object.assign(this.meta, { marks })
          return code.replace(/ \/\/ \[!code (\+\+|--)\]$/gm, '')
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
        text: '献立帖（試し書き）',
        items: [
          { text: '1. 献立帖を開く', link: '/guide/kondate/01-first-book' },
          { text: '2. 料理を書く', link: '/guide/kondate/02-dish' },
          { text: '3. 絵と色を付ける', link: '/guide/kondate/03-picture' }
        ]
      },
      {
        text: 'はじめてのブック',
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
