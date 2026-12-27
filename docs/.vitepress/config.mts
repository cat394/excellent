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
        text: 'はじめてのブック　初心者編',
        items: [
          { text: '1. カフェを開く', link: '/guide/01-first-book' },
          { text: '2. メニューを書く', link: '/guide/02-cafe-menu' },
          { text: '3. 写真と色を付ける', link: '/guide/03-cafe-menu-photo' },
          { text: '4. メニューを楽に直す', link: '/guide/04-cafe-menu-yaml' }
        ]
      },
      {
        text: 'はじめてのブック　中級者編',
        items: [
          { text: '5. 売上を計算する', link: '/guide/05-cafe-sales' },
          { text: '6. シフトを組む', link: '/guide/06-cafe-shift' },
          { text: '7. 利益を見る', link: '/guide/07-cafe-profit' }
        ]
      },
      {
        text: 'はじめてのブック　上級者編',
        items: [
          { text: '8. 買い出しに行く', link: '/guide/08-cafe-shopping' },
          { text: '9. 店を着せ替える', link: '/guide/09-cafe-theme' },
          { text: '10. 2号店を開く', link: '/guide/10-cafe-component' }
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
