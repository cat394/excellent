---
outline: false
prev: false
next: false
---

<script setup>
import { withBase } from 'vitepress'

const courses = [
  {
    level: '初級',
    title: '料理の表',
    link: '/guide/beginner/01-open',
    make: '絵と時間の入った、今日の献立を1枚作ります。',
    learn: 'XML、表、絵、式、色と線、印刷'
  },
  {
    level: '中級',
    title: '買い物帖',
    link: '/guide/intermediate/01-open',
    make: '買う物と合計の入った、一週間の買い物帖を作ります。次の週も、同じ形で作れます。',
    learn: 'YAML、くり返し、条件、選べるセル'
  },
  {
    level: '上級',
    title: '一週間の献立帖',
    link: '/guide/advanced/01-open',
    make: '料理の一覧、一週間の予定、1品ずつの作り方を、1冊にまとめます。',
    learn: '色と見た目の名前、日付、コンポーネント'
  }
]
</script>

# 初心者向けチュートリアル

身近なものを作りながら、excellent の書き方を覚えます。どのコースも9章で、1つのブックが完成します。

初めてのときは、初級から始めてください。中級は初級を、上級は初級と中級を読んだ人に向けて書いています。

<a v-for="course in courses" :key="course.link" class="course" :href="withBase(course.link)">
  <span class="course-title">{{ course.level }}：{{ course.title }}</span>
  <span>{{ course.make }}</span>
  <span class="course-learn">覚えること：{{ course.learn }}</span>
</a>

まだ `excellent.xlsm` の準備をしていないときは、先に[使い方](/guide/getting-started)の手順1〜4をすませておきます。
