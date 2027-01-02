import { fileURLToPath } from 'node:url'
import { defineConfig } from 'vitepress'
import { renderSheet } from './sheet'

// 日本語の文は単語の間にスペースがないので、ブラウザーの機能で単語に区切って検索する
// （検索の画面でも使うので、外の変数を使わずに、この関数の中だけで書く）
function tokenize(text: string): string[] {
  const segmenter = new Intl.Segmenter('ja', { granularity: 'word' })
  return [...segmenter.segment(text)].filter((s) => s.isWordLike).map((s) => s.segment)
}

// 「はじめに」の目次。使い方、学習コースの一覧、困ったときの3つのページに出す
// 学習コースの一覧。docs/courses/index.md と同じカテゴリ、同じ並びにする
const courseList = [
  { text: '学習コース', link: '/courses/' },
  {
    text: '基礎',
    items: [
      { text: '基礎①：今日の献立', link: '/courses/basics-1/01-open' },
      { text: '基礎②：献立をくり返しで書く', link: '/courses/basics-2/01-open' },
      { text: '基礎③：買う物を足す', link: '/courses/basics-3/01-open' },
      { text: '基礎④：一週間分にする', link: '/courses/basics-4/01-open' }
    ]
  },
  {
    text: '応用',
    items: [
      {
        text: 'スタイリング',
        items: [
          { text: '色と見た目に名前を付ける', link: '/courses/guide/names' },
          { text: 'テーマ色を設定できるようにする', link: '/courses/guide/theme' }
        ]
      },
      {
        text: 'テンプレート構文',
        items: [
          { text: '行に番号を付ける', link: '/courses/guide/number' },
          { text: '受け取る値を決める', link: '/courses/guide/param' }
        ]
      },
      {
        text: 'コンポーネント',
        items: [
          { text: 'コンポーネントを作る', link: '/courses/guide/component' },
          { text: 'コンポーネントに中身を渡す', link: '/courses/guide/slot' }
        ]
      },
      { text: '応用①：料理の数だけシートを作る', link: '/courses/applied-1/01-open' },
      { text: '応用②：タイトルを1か所に書く', link: '/courses/applied-2/01-open' },
      { text: '応用③：シートの形を1か所に書く', link: '/courses/applied-3/01-open' },
      { text: '応用④：書き間違いに気づく', link: '/courses/applied-4/01-open' },
      { text: '応用⑤：絵を入れる', link: '/courses/applied-5/01-open' },
      { text: '応用⑥：シートごとに色を変える', link: '/courses/applied-6/01-open' }
    ]
  },
  {
    text: 'グラフと見せ方',
    items: [
      { text: 'グラフ：家計簿', link: '/courses/chart/01-open' },
      { text: '見せ方：旅のしおり', link: '/courses/layout/01-open' }
    ]
  },
  {
    text: '機能から探す',
    items: [
      { text: 'コンポーネントの機能', link: '/courses/component/' }
    ]
  }
]

const start = [
  {
    text: 'はじめに',
    items: [
      { text: '使い方', link: '/usage' },
      { text: '学習コース', link: '/courses/' },
      { text: '困ったとき', link: '/troubleshooting' }
    ]
  }
]

export default defineConfig({
  lang: 'ja',
  title: 'excellent',
  description: 'HTMLに似たXMLから、Excelのブックを作るVBA',
  base: '/excellent/',
  cleanUrls: true,
  // ほかのページに取り込む部分
  srcExclude: ['parts/**'],
  // examples の絵や写真を、ページから @examples/… と書いて使う
  // （docs の外にあるので、../ で書くと npm run dev で出ない）
  vite: {
    resolve: { alias: { '@examples': fileURLToPath(new URL('../../examples', import.meta.url)) } },
    server: { fs: { allow: ['..'] } }
  },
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
      const fence = md.renderer.rules.fence!
      md.renderer.rules.fence = (...args) => {
        const { info, content } = args[0][args[1]]
        return info.startsWith('sheet ') ? renderSheet(md, info, content) : fence(...args)
      }
    }
  },
  themeConfig: {
    nav: [
      { text: '使い方', link: '/usage' },
      { text: '学習コース', link: '/courses/' },
      { text: 'リファレンス', link: '/reference' },
      { text: '変更履歴', link: 'https://github.com/cat394/excellent/blob/main/CHANGELOG.md' },
      { text: 'ダウンロード', link: 'https://github.com/cat394/excellent/releases/latest' }
    ],
    // 基礎①などのページでは、そのコースの章だけを出す
    sidebar: {
      '/courses/basics-1/': [
        {
          text: '基礎①：今日の献立',
          items: [
            { text: '1. できあがりを見る', link: '/courses/basics-1/01-open' },
            { text: '2. タイトルを書く', link: '/courses/basics-1/02-title' },
            { text: '3. 表を作る', link: '/courses/basics-1/03-table' },
            { text: '4. 列の幅を決める', link: '/courses/basics-1/04-width' },
            { text: '5. 絵を入れる', link: '/courses/basics-1/05-picture' },
            { text: '6. 合計の時間を計算する', link: '/courses/basics-1/06-total' },
            { text: '7. タイトルと見出しに色を付ける', link: '/courses/basics-1/07-color' },
            { text: '8. 表に線を引いて整える', link: '/courses/basics-1/08-line' },
            { text: '9. 献立を印刷する', link: '/courses/basics-1/09-print' }
          ]
        }
      ],
      '/courses/basics-2/': [
        {
          text: '基礎②：献立をくり返しで書く',
          items: [
            { text: '1. できあがりを見る', link: '/courses/basics-2/01-open' },
            { text: '2. 基礎①の献立を用意する', link: '/courses/basics-2/02-base' },
            { text: '3. 同じ文字に名前を付けて使う', link: '/courses/basics-2/03-const' },
            { text: '4. 料理を作る順番を並べる', link: '/courses/basics-2/04-array' },
            { text: '5. 料理を作る順番をくり返しで書く', link: '/courses/basics-2/05-each' },
            { text: '6. 日にちと人数を書く', link: '/courses/basics-2/06-object' },
            { text: '7. 料理を並べる', link: '/courses/basics-2/07-dishes' },
            { text: '8. 料理の表をくり返しで書く', link: '/courses/basics-2/08-rows' },
            { text: '9. 合計の式を、料理が増えても使える形にする', link: '/courses/basics-2/09-total' },
            { text: '10. 料理を増やす', link: '/courses/basics-2/10-add' }
          ]
        }
      ],
      '/courses/basics-3/': [
        {
          text: '基礎③：買う物を足す',
          items: [
            { text: '1. できあがりを見る', link: '/courses/basics-3/01-open' },
            { text: '2. 基礎②の献立を用意する', link: '/courses/basics-3/02-base' },
            { text: '3. 2枚目のシートを足す', link: '/courses/basics-3/03-sheet' },
            { text: '4. 買う物を並べる', link: '/courses/basics-3/04-items' },
            { text: '5. 1行ずつ金額を計算する', link: '/courses/basics-3/05-formula' },
            { text: '6. 買う物の合計を出す', link: '/courses/basics-3/06-total' },
            { text: '7. 旬の物に印を付ける', link: '/courses/basics-3/07-if' },
            { text: '8. 「済」を選べるようにする', link: '/courses/basics-3/08-rule' },
            { text: '9. 買った物に線を引く', link: '/courses/basics-3/09-done' },
            { text: '10. 買う物を足して、表を印刷する', link: '/courses/basics-3/10-print' }
          ]
        }
      ],
      '/courses/basics-4/': [
        {
          text: '基礎④：一週間分にする',
          items: [
            { text: '1. できあがりを見る', link: '/courses/basics-4/01-open' },
            { text: '2. 基礎③のブックを用意する', link: '/courses/basics-4/02-base' },
            { text: '3. タイトルを別のファイルに移す', link: '/courses/basics-4/03-title' },
            { text: '4. YAML でオブジェクトを書く', link: '/courses/basics-4/04-object' },
            { text: '5. YAML で配列を書く', link: '/courses/basics-4/05-array' },
            { text: '6. YAML でオブジェクトの配列を書く', link: '/courses/basics-4/06-items' },
            { text: '7. 一週間の日付を並べる', link: '/courses/basics-4/07-dates' },
            { text: '8. 日ごとのおかずを入れる', link: '/courses/basics-4/08-plan' },
            { text: '9. 土曜と日曜に色を付ける', link: '/courses/basics-4/09-weekend' }
          ]
        }
      ],
      // 応用のガイドは、1つが1ページ。どのページにも、全部のガイドを出す
      '/courses/guide/': [
        {
          text: 'スタイリング',
          items: [
            { text: '色と見た目に名前を付ける', link: '/courses/guide/names' },
            { text: 'テーマ色を設定できるようにする', link: '/courses/guide/theme' }
          ]
        },
        {
          text: 'テンプレート構文',
          items: [
            { text: '行に番号を付ける', link: '/courses/guide/number' },
            { text: '受け取る値を決める', link: '/courses/guide/param' }
          ]
        },
        {
          text: 'コンポーネント',
          items: [
            { text: 'コンポーネントを作る', link: '/courses/guide/component' },
            { text: 'コンポーネントに中身を渡す', link: '/courses/guide/slot' }
          ]
        }
      ],
      '/courses/applied-1/': [
        {
          text: '応用①：料理の数だけシートを作る',
          items: [
            { text: '1. できあがりを見る', link: '/courses/applied-1/01-open' },
            { text: '2. 基礎④のブックを用意する', link: '/courses/applied-1/02-base' },
            { text: '3. 色に名前を付ける', link: '/courses/applied-1/03-var' },
            { text: '4. 見た目に名前を付ける', link: '/courses/applied-1/04-class' },
            { text: '5. ごはんの作り方を YAML に書く', link: '/courses/applied-1/05-recipe' },
            { text: '6. ごはんのシートを足す', link: '/courses/applied-1/06-rice' },
            { text: '7. ごはんの作り方を表に並べる', link: '/courses/applied-1/07-table' },
            { text: '8. ごはんの作り方に番号を付ける', link: '/courses/applied-1/08-number' },
            { text: '9. ほかの料理の作り方も書く', link: '/courses/applied-1/09-others' },
            { text: '10. 料理の数だけシートを作る', link: '/courses/applied-1/10-sheets' },
            { text: '11. 料理にかかる時間を書く', link: '/courses/applied-1/11-minutes' }
          ]
        }
      ],
      '/courses/applied-2/': [
        {
          text: '応用②：タイトルを1か所に書く',
          items: [
            { text: '1. できあがりを見る', link: '/courses/applied-2/01-open' },
            { text: '2. 応用①のブックを用意する', link: '/courses/applied-2/02-base' },
            { text: '3. タイトルを別の XML ファイルに移す', link: '/courses/applied-2/03-file' },
            { text: '4. タイトルのファイルを使う', link: '/courses/applied-2/04-use' },
            { text: '5. タイトルの文字を渡す', link: '/courses/applied-2/05-text' },
            { text: '6. タイトルを広げる列の数も渡す', link: '/courses/applied-2/06-columns' },
            { text: '7. タイトルのファイルを全部のシートで使う', link: '/courses/applied-2/07-all' },
            { text: '8. タイトルの見た目を変える', link: '/courses/applied-2/08-look' }
          ]
        }
      ],
      '/courses/applied-3/': [
        {
          text: '応用③：シートの形を1か所に書く',
          items: [
            { text: '1. できあがりを見る', link: '/courses/applied-3/01-open' },
            { text: '2. 応用②のブックを用意する', link: '/courses/applied-3/02-base' },
            { text: '3. シートの形を別の XML ファイルに移す', link: '/courses/applied-3/03-file' },
            { text: '4. シートの形を「一週間の予定」で使う', link: '/courses/applied-3/04-week' },
            { text: '5. シートの形を「今日の献立」と「買う物」で使う', link: '/courses/applied-3/05-two' },
            { text: '6. シートの形を作り方のシートで使う', link: '/courses/applied-3/06-recipe' },
            { text: '7. 作り方のシートを別の XML ファイルに移す', link: '/courses/applied-3/07-recipe-file' },
            { text: '8. 料理の作り方の配列を渡す', link: '/courses/applied-3/08-array' },
            { text: '9. メモのシートを足す', link: '/courses/applied-3/09-memo' }
          ]
        }
      ],
      '/courses/applied-4/': [
        {
          text: '応用④：書き間違いに気づく',
          items: [
            { text: '1. できあがりを見る', link: '/courses/applied-4/01-open' },
            { text: '2. 応用③のブックを用意する', link: '/courses/applied-4/02-base' },
            { text: '3. 作り方のシートが受け取る値を書く', link: '/courses/applied-4/03-recipe' },
            { text: '4. タイトルとシートの形が受け取る値を書く', link: '/courses/applied-4/04-others' },
            { text: '5. YAML のタイトルと日付の種類を書く', link: '/courses/applied-4/05-book' },
            { text: '6. YAML のオブジェクトと配列の種類を書く', link: '/courses/applied-4/06-object' },
            { text: '7. YAML の予定と料理の種類を書く', link: '/courses/applied-4/07-list' },
            { text: '8. 書かなくてもよい値を決める', link: '/courses/applied-4/08-default' }
          ]
        }
      ],
      '/courses/applied-5/': [
        {
          text: '応用⑤：絵を入れる',
          items: [
            { text: '1. できあがりを見る', link: '/courses/applied-5/01-open' },
            { text: '2. 応用④のブックを用意する', link: '/courses/applied-5/02-base' },
            { text: '3. タイトルに印を付ける', link: '/courses/applied-5/03-mark' },
            { text: '4. 作り方のシートに写真を入れる', link: '/courses/applied-5/04-photo' },
            { text: '5. 料理ごとに写真を変える', link: '/courses/applied-5/05-pass' },
            { text: '6. YAML を別のフォルダーに移す', link: '/courses/applied-5/06-folder' },
            { text: '7. 写真のない料理を足す', link: '/courses/applied-5/07-default' }
          ]
        }
      ],
      '/courses/applied-6/': [
        {
          text: '応用⑥：シートごとに色を変える',
          items: [
            { text: '1. できあがりを見る', link: '/courses/applied-6/01-open' },
            { text: '2. 応用⑤のブックを用意する', link: '/courses/applied-6/02-base' },
            { text: '3. 色がどこまで変わるかを見る', link: '/courses/applied-6/03-reach' },
            { text: '4. 作り方のシートだけで使う見た目を作る', link: '/courses/applied-6/04-class' },
            { text: '5. 作り方のシートだけで使う色に名前を付ける', link: '/courses/applied-6/05-var' },
            { text: '6. 表の見出しの色を変える', link: '/courses/applied-6/06-same' },
            { text: '7. タイトルの色を、使う側で変えられるようにする', link: '/courses/applied-6/07-title' },
            { text: '8. 作り方のシートのタイトルの色を変える', link: '/courses/applied-6/08-nest' },
            { text: '9. 担当を選べるようにする', link: '/courses/applied-6/09-rule' }
          ]
        }
      ],
      '/courses/component/': [
        {
          text: 'コンポーネントの機能',
          link: '/courses/component/',
          items: [
            { text: 'コンポーネントを作って読み込む', link: '/courses/component/create' },
            { text: '属性で値を渡す', link: '/courses/component/attribute' },
            { text: '配列やオブジェクトを渡す', link: '/courses/component/array' },
            { text: '属性の型付け', link: '/courses/component/type' },
            { text: '属性をオプションにする', link: '/courses/component/optional' },
            { text: '&lt;slot/&gt; で中身を受け取る', link: '/courses/component/slot' },
            { text: 'コンポーネント内で別のコンポーネントを使う', link: '/courses/component/nest' },
            { text: '画像のパスを渡す', link: '/courses/component/path' },
            { text: 'コンポーネント内だけの &lt;class&gt; と &lt;var&gt; を作る', link: '/courses/component/style' },
            { text: '&lt;var&gt; の値を外部から受け取れるようにする', link: '/courses/component/var' },
            { text: 'コンポーネント内だけの &lt;rule&gt; と &lt;condition&gt; を作る', link: '/courses/component/rule' },
            { text: 'コンポーネントのスコープ', link: '/courses/component/scope' },
            { text: '1枚のシートで同じコンポーネントを2回使う', link: '/courses/component/name' }
          ]
        }
      ],
      '/courses/chart/': [
        {
          text: 'グラフ：家計簿',
          items: [
            { text: '1. できあがりを見る', link: '/courses/chart/01-open' },
            { text: '2. もとになるブックを用意する', link: '/courses/chart/02-base' },
            { text: '3. 長い表を見やすくする', link: '/courses/chart/03-long' },
            { text: '4. 支出を分類ごとに合計する', link: '/courses/chart/04-group' },
            { text: '5. 棒グラフを作る', link: '/courses/chart/05-bar' },
            { text: '6. グラフにタイトルと数字を付ける', link: '/courses/chart/06-label' },
            { text: '7. 予算の線を重ねる', link: '/courses/chart/07-line' },
            { text: '8. 割合を円グラフにする', link: '/courses/chart/08-pie' },
            { text: '9. 家計簿を印刷する', link: '/courses/chart/09-print' }
          ]
        }
      ],
      '/courses/layout/': [
        {
          text: '見せ方：旅のしおり',
          items: [
            { text: '1. できあがりを見る', link: '/courses/layout/01-open' },
            { text: '2. もとになるブックを用意する', link: '/courses/layout/02-base' },
            { text: '3. 1日の予定を並べる', link: '/courses/layout/03-plans' },
            { text: '4. 日にちのセルをつなげる', link: '/courses/layout/04-rowspan' },
            { text: '5. 予定の書き方を種類によって変える', link: '/courses/layout/05-else' },
            { text: '6. 移動と宿の行に色を付ける', link: '/courses/layout/06-choose' },
            { text: '7. メモを読みやすくする', link: '/courses/layout/07-memo' },
            { text: '8. 宿と持ち物のシートを足す', link: '/courses/layout/08-sheets' },
            { text: '9. セルにリンクを付ける', link: '/courses/layout/09-link' },
            { text: '10. しおりを横向きに印刷する', link: '/courses/layout/10-print' }
          ]
        }
      ],
      '/usage': start,
      '/troubleshooting': start,
      '/courses/': courseList,
      '/notes/': [
        {
          text: '開発備忘録',
          items: [
            { text: '一覧', link: '/notes/' },
            { text: '大きさの書き方', link: '/notes/size' },
            { text: 'param宣言と import宣言', link: '/notes/declaration' },
            { text: '宣言とブロック', link: '/notes/terms' },
            { text: 'タグを分けるか、type で分けるか', link: '/notes/tag-or-type' },
            { text: '&lt;var&gt; を外から変える書き方', link: '/notes/var' },
            { text: 'リンク', link: '/notes/link' }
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
            { text: '&lt;img&gt;', link: '/tags/img' },
            { text: '&lt;callout&gt;', link: '/tags/callout' }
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
            { text: '&lt;case&gt;', link: '/tags/case' }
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
          text: 'テンプレート構文',
          collapsed: true,
          items: [
            { text: '式', link: '/template/expression' },
            { text: '#if', link: '/template/if' },
            { text: '三項演算子', link: '/template/ternary' },
            { text: '#each', link: '/template/each' },
            { text: 'const', link: '/template/const' },
            { text: 'param', link: '/template/param' },
            { text: 'import', link: '/template/import' }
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
            { text: 'YAMLファイル', link: '/template/yaml' },
            { text: 'スコープ', link: '/scope' },
            { text: '注意点', link: '/caveats' },
            { text: '開発', link: '/development' },
            { text: '開発備忘録', link: '/notes/' },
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
