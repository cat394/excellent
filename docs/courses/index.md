---
outline: false
prev: false
next: false
---

<script setup>
import { withBase } from 'vitepress'

const courses = {
  basics: [
    {
      level: '基礎①',
      title: '今日の献立',
      link: '/courses/basics-1/01-open',
      make: '絵と時間の入った、今日の献立を1枚作ります。',
      learn: 'XML、表、絵、式、色と線、印刷'
    },
    {
      level: '基礎②',
      title: '献立をくり返しで書く',
      link: '/courses/basics-2/01-open',
      make: '基礎①の献立を育てます。料理を1行書くだけで、表の行も合計も増えるようになります。',
      learn: '変数、配列、くり返し、オブジェクト'
    },
    {
      level: '基礎③',
      title: '買う物を足す',
      link: '/courses/basics-3/01-open',
      make: '献立のブックに、買う物のシートを足します。金額を計算して、買った物に線を引けるようにします。',
      learn: '2枚目のシート、行ごとの計算、真偽値と条件、選べるセル、変わる見た目'
    },
    {
      level: '基礎④',
      title: '一週間分にする',
      link: '/courses/basics-4/01-open',
      make: '値を別のファイルに分けて、一週間の予定のシートを足します。来週の分も、値を書き換えるだけで作れます。',
      learn: 'YAML、日付の関数、くり返しの中のくり返し'
    }
  ],
  styling: [
    {
      title: '色と見た目に名前を付ける',
      link: '/courses/guide/names',
      make: '表の色やタイトルの大きさを、1か所で変えられるようにします。',
      learn: '<var>、<class>'
    },
    {
      title: 'テーマ色を設定できるようにする',
      link: '/courses/guide/theme',
      make: 'ブック全体で使う色を、YAML の1行で決められるようにします。省略したときの色も決めます。',
      learn: '<var> に渡す値、YAML に書く色、三項演算子'
    }
  ],
  template: [
    {
      title: '行に番号を付ける',
      link: '/courses/guide/number',
      make: 'くり返しで作った表の行に、1 から始まる番号を付けます。',
      learn: 'くり返しの番号'
    },
    {
      title: '受け取る値を決める',
      link: '/courses/guide/param',
      make: 'YAML に合わない値を書いたときに、直す所が「ログ」シートで分かるようにします。',
      learn: 'param宣言、オプションの値'
    }
  ],
  component: [
    {
      title: 'コンポーネントを作る',
      link: '/courses/guide/component',
      make: 'シートのタイトルを1つのファイルに書いて、何枚ものシートで使います。',
      learn: 'コンポーネント、コンポーネントに渡す値'
    },
    {
      title: 'コンポーネントに中身を渡す',
      link: '/courses/guide/slot',
      make: 'シートの形を1つのファイルに書いて、表だけをシートごとに変えます。',
      learn: '<slot/>'
    }
  ],
  applied: [
    {
      level: '応用①',
      title: '料理の数だけシートを作る',
      link: '/courses/applied-1/01-open',
      make: '料理の作り方のシートを足します。YAML に料理を1つ足すだけで、シートも1枚増えるようになります。',
      learn: '色と見た目の名前、オブジェクトの中の配列、番号の付くくり返し、シートのくり返し'
    },
    {
      level: '応用②',
      title: 'タイトルを1か所に書く',
      link: '/courses/applied-2/01-open',
      make: '8枚のシートのタイトルを1つの XML ファイルに書いて、見た目を1か所で変えられるようにします。',
      learn: 'コンポーネント、コンポーネントに渡す値'
    },
    {
      level: '応用③',
      title: 'シートの形を1か所に書く',
      link: '/courses/applied-3/01-open',
      make: 'シートの形を1つの XML ファイルに書きます。最後に、メモのシートを足して9枚にします。',
      learn: 'コンポーネントに渡すタグと配列、コンポーネントの中のコンポーネント'
    },
    {
      level: '応用④',
      title: '書き間違いに気づく',
      link: '/courses/applied-4/01-open',
      make: 'YAML の書き忘れや打ち間違いが、「ログ」シートで分かるようにします。',
      learn: '渡す値の名前と種類、オプションの値'
    },
    {
      level: '応用⑤',
      title: '絵を入れる',
      link: '/courses/applied-5/01-open',
      make: '応用④のブックに、タイトルの印と料理の写真を入れます。写真のない料理には、代わりの絵が入ります。',
      learn: 'src に書く場所、場所を渡すこと、場所を省略したときの絵'
    },
    {
      level: '応用⑥',
      title: 'シートごとに色を変える',
      link: '/courses/applied-6/01-open',
      make: '作り方のシートだけを茶色に変えて、担当する人を選べるようにします。',
      learn: 'コンポーネントの中の色と見た目、使う側から変えられる色、入力規則'
    }
  ],
  looks: [
    {
      level: 'グラフ',
      title: '家計簿',
      link: '/courses/chart/01-open',
      make: '1か月に使ったお金から、分類ごとの合計と、3つのグラフを作ります。',
      learn: 'グラフ、分類ごとの集計、絞り込み、長い表の印刷'
    },
    {
      level: '見せ方',
      title: '旅のしおり',
      link: '/courses/layout/01-open',
      make: '3日間の予定を写真と一緒に並べ、宿と持ち物も1冊にまとめます。',
      learn: '縦につなげるセル、条件による書き分け、文字の一部の色、リンク、横向きの印刷'
    }
  ]
}
</script>

# 学習コース

身近なものを作りながら、excellent の書き方を覚えます。どのコースも、最後まで進むと1つのブックが完成します。

| カテゴリ | こんなとき |
|---|---|
| [基礎](#basics) | 初めて使う |
| [応用](#applied) | 基礎のブックを育てながら、コンポーネントまで覚えたい |
| [グラフと見せ方](#looks) | グラフや、しおりのような見た目を作りたい |
| [機能から探す](#feature) | 知りたい機能の書き方だけを見たい |

まだ `excellent.xlsm` の準備をしていないときは、先に[使い方](/usage)の手順1〜4をすませておきます。

## 基礎 {#basics}

基礎①から順に進んでください。前のコースで作った献立のブックを、次のコースで育てていきます。

<a v-for="course in courses.basics" :key="course.link" class="course" :href="withBase(course.link)">
  <span class="course-title">{{ course.level }}：{{ course.title }}</span>
  <span>{{ course.make }}</span>
  <span class="course-learn">覚えること：{{ course.learn }}</span>
</a>

## 応用 {#applied}

### スタイリング {#styling}

<a v-for="course in courses.styling" :key="course.link" class="course" :href="withBase(course.link)">
  <span class="course-title">{{ course.title }}</span>
  <span>{{ course.make }}</span>
  <span class="course-learn">覚えること：{{ course.learn }}</span>
</a>

### テンプレート構文 {#template}

<a v-for="course in courses.template" :key="course.link" class="course" :href="withBase(course.link)">
  <span class="course-title">{{ course.title }}</span>
  <span>{{ course.make }}</span>
  <span class="course-learn">覚えること：{{ course.learn }}</span>
</a>

### コンポーネント {#component}

<a v-for="course in courses.component" :key="course.link" class="course" :href="withBase(course.link)">
  <span class="course-title">{{ course.title }}</span>
  <span>{{ course.make }}</span>
  <span class="course-learn">覚えること：{{ course.learn }}</span>
</a>

### 応用①〜⑥ {#story}

基礎④の続きです。応用①から順に進んでください。

<a v-for="course in courses.applied" :key="course.link" class="course" :href="withBase(course.link)">
  <span class="course-title">{{ course.level }}：{{ course.title }}</span>
  <span>{{ course.make }}</span>
  <span class="course-learn">覚えること：{{ course.learn }}</span>
</a>

## グラフと見せ方 {#looks}

基礎④まで読めば、どちらからでも始められます。応用を先に読まなくてもかまいません。

<a v-for="course in courses.looks" :key="course.link" class="course" :href="withBase(course.link)">
  <span class="course-title">{{ course.level }}：{{ course.title }}</span>
  <span>{{ course.make }}</span>
  <span class="course-learn">覚えること：{{ course.learn }}</span>
</a>

## 機能から探す {#feature}

サンプルコードと短い説明だけのページです。知りたい機能だけを読めます。

<a class="course" :href="withBase('/courses/component/')">
  <span class="course-title">コンポーネントの機能</span>
  <span>コンポーネントの機能を、1ページに1つずつ、サンプルコードで紹介します。</span>
  <span class="course-learn">型付け、オプションの属性、&lt;slot/&gt;、画像のパス、外部から受け取る &lt;var&gt;、スコープなど</span>
</a>
