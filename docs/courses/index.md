---
outline: false
prev: false
next: false
---

<script setup>
import { withBase } from 'vitepress'

const courses = [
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
    level: '中級',
    title: '買い物帖',
    link: '/courses/intermediate/01-open',
    make: '買う物と合計の入った、一週間の買い物帖を作ります。値を書き換えれば、次の週も使えます。',
    learn: '変数、配列、くり返し、オブジェクト、条件'
  },
  {
    level: '上級',
    title: '一週間の献立帖',
    link: '/courses/advanced/01-open',
    make: '料理の一覧、一週間の予定、1品ずつの作り方を、1冊にまとめます。',
    learn: 'YAML、色と見た目の名前、日付、コンポーネント'
  },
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
</script>

# 学習コース

身近なものを作りながら、excellent の書き方を覚えます。どのコースも、10章までで1つのブックが完成します。

初めてのときは、基礎①から順に進んでください。前のコースで作ったものを、次のコースで育てていきます。中級は基礎①を、上級は基礎①と中級を読んだ人に向けて書いています。グラフと見せ方は、上級の3章まで読めば、どちらからでも始められます。

<a v-for="course in courses" :key="course.link" class="course" :href="withBase(course.link)">
  <span class="course-title">{{ course.level }}：{{ course.title }}</span>
  <span>{{ course.make }}</span>
  <span class="course-learn">覚えること：{{ course.learn }}</span>
</a>

まだ `excellent.xlsm` の準備をしていないときは、先に[使い方](/usage)の手順1〜4をすませておきます。
