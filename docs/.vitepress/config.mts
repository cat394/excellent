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
  // ほかのページに取り込む部分
  srcExclude: ['parts/**'],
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
      { text: '使い方', link: '/guide/getting-started' },
      // 狭い画面では、メニューが右にはみ出すので、「初心者向け」を隠す（theme/style.css）
      { text: '<span class="nav-wide">初心者向け</span>チュートリアル', link: '/guide/tutorial' },
      { text: 'リファレンス', link: '/reference' },
      { text: '変更履歴', link: 'https://github.com/cat394/excellent/blob/main/CHANGELOG.md' },
      { text: 'ダウンロード', link: 'https://github.com/cat394/excellent/releases/latest' }
    ],
    // 初級・中級・上級のページでは、そのコースの章だけを出す
    sidebar: {
      '/guide/beginner/': [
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
        }
      ],
      '/guide/intermediate/': [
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
        }
      ],
      '/guide/advanced/': [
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
        }
      ],
      '/guide/': [
        {
          text: 'はじめに',
          items: [
            { text: '使い方', link: '/guide/getting-started' },
            { text: '初心者向けチュートリアル', link: '/guide/tutorial' },
            { text: '困ったとき', link: '/guide/troubleshooting' }
          ]
        }
      ],
      // ほかは、リファレンス。/reference の一覧と、同じ並びにする
      // collapsed: true の見出しは、初めは閉じておく。見ているページの見出しは、自動で開く
      '/': [
        // タグは、名前だけを並べる（text は HTML として読まれるので、< は &lt; と書く）
        {
          text: 'ブックとシート',
          collapsed: true,
          items: [
            { text: '&lt;book&gt;', link: '/tags/book' },
            { text: '&lt;head&gt;', link: '/tags/head' },
            { text: '&lt;sheet&gt;', link: '/tags/sheet' },
            { text: '&lt;column&gt;', link: '/tags/column' },
            { text: '&lt;row&gt;', link: '/tags/row' },
            { text: '&lt;freeze&gt;', link: '/tags/freeze' }
          ]
        },
        {
          text: 'セルと表',
          collapsed: true,
          items: [
            { text: '&lt;cell&gt;', link: '/tags/cell' },
            { text: '&lt;table&gt;', link: '/tags/table' },
            { text: '&lt;tr&gt;', link: '/tags/tr' },
            { text: '&lt;th&gt;', link: '/tags/th' },
            { text: '&lt;td&gt;', link: '/tags/td' },
            { text: '&lt;span&gt;', link: '/tags/span' },
            { text: '&lt;br&gt;', link: '/tags/br' },
            { text: '&lt;img&gt;', link: '/tags/img' }
          ]
        },
        {
          text: '見た目と規則',
          collapsed: true,
          items: [
            { text: '&lt;class&gt;', link: '/tags/class' },
            { text: '&lt;var&gt;', link: '/tags/var' },
            { text: '&lt;rule&gt;', link: '/tags/rule' },
            { text: '&lt;option&gt;', link: '/tags/option' },
            { text: '&lt;condition&gt;', link: '/tags/condition' },
            { text: '&lt;highlight&gt;', link: '/tags/highlight' }
          ]
        },
        {
          text: 'グラフ',
          collapsed: true,
          items: [
            { text: '&lt;chart&gt;', link: '/tags/chart' },
            { text: '&lt;bar&gt;', link: '/tags/bar' },
            { text: '&lt;line&gt;', link: '/tags/line' },
            { text: '&lt;pie&gt;', link: '/tags/pie' },
            { text: '&lt;label&gt;', link: '/tags/label' },
            { text: '&lt;axis&gt;', link: '/tags/axis' },
            { text: '&lt;title&gt;', link: '/tags/title' },
            { text: '&lt;legend&gt;', link: '/tags/legend' }
          ]
        },
        {
          text: '印刷設定',
          collapsed: true,
          items: [
            { text: '&lt;print&gt;', link: '/tags/print' },
            { text: '&lt;header&gt;', link: '/tags/header' },
            { text: '&lt;footer&gt;', link: '/tags/footer' },
            { text: '&lt;left&gt;', link: '/tags/left' },
            { text: '&lt;center&gt;', link: '/tags/center' },
            { text: '&lt;right&gt;', link: '/tags/right' },
            { text: '&lt;pagenumber&gt;', link: '/tags/pagenumber' },
            { text: '&lt;pagecount&gt;', link: '/tags/pagecount' },
            { text: '&lt;printdate&gt;', link: '/tags/printdate' },
            { text: '&lt;printtime&gt;', link: '/tags/printtime' },
            { text: '&lt;filename&gt;', link: '/tags/filename' },
            { text: '&lt;filepath&gt;', link: '/tags/filepath' },
            { text: '&lt;sheetname&gt;', link: '/tags/sheetname' }
          ]
        },
        {
          text: 'コンポーネント',
          collapsed: true,
          items: [
            { text: '&lt;component&gt;', link: '/tags/component' },
            { text: '&lt;import&gt;', link: '/tags/import' },
            { text: '&lt;param&gt;', link: '/tags/param' },
            { text: '&lt;slot&gt;', link: '/tags/slot' }
          ]
        },
        {
          text: '共通の属性',
          collapsed: true,
          items: [
            { text: '値の種類', link: '/attributes/values' },
            { text: 'address', link: '/attributes/address' },
            { text: 'class', link: '/attributes/class' },
            { text: 'type', link: '/attributes/type' },
            { text: 'format', link: '/attributes/format' },
            { text: 'formula-r1c1', link: '/attributes/formula-r1c1' },
            { text: 'colspan', link: '/attributes/colspan' },
            { text: 'rowspan', link: '/attributes/rowspan' },
            { text: 'name', link: '/attributes/name' },
            { text: 'link', link: '/attributes/link' },
            { text: 'src', link: '/attributes/src' }
          ]
        },
        {
          text: 'テンプレート',
          collapsed: true,
          items: [
            { text: '式', link: '/template/expression' },
            { text: '#if', link: '/template/if' },
            { text: '#each', link: '/template/each' },
            { text: 'const', link: '/template/const' },
            { text: 'YAMLファイル', link: '/template/yaml' }
          ]
        },
        {
          text: '関数',
          collapsed: true,
          items: [
            { text: 'dates', link: '/functions/dates' },
            { text: 'group', link: '/functions/group' }
          ]
        },
        {
          text: 'そのほか',
          collapsed: true,
          items: [
            { text: 'スコープ', link: '/scope' },
            { text: '注意点', link: '/caveats' },
            { text: '開発', link: '/development' },
            { text: '謝辞', link: '/acknowledgements' }
          ]
        }
      ]
    },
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
