<!-- 同じ表を、列ごとに読んだときと、行ごとに読んだときの図。表のセルと、そのセルから立つ棒を、同じ色にする -->
<script setup lang="ts">
const months = ['4月', '5月', '6月']
const stores = ['東京店', '大阪店']
const sales = [
  [820, 860, 910],
  [510, 530, 560]
]
const figures = [
  { byRow: false, title: 'transposed="false"（書かないとき）', note: '列ごとに読む', groups: stores, bars: months },
  { byRow: true, title: 'transposed="true"', note: '行ごとに読む', groups: months, bars: stores }
]

const width = 320
const base = 150
const barWidth = 30
const gap = 2

// 横軸の group 番目に立つ、bar 番目の棒
function drawBars(figure: (typeof figures)[number]) {
  const step = width / figure.groups.length
  return figure.groups.flatMap((_, group) =>
    figure.bars.map((_, bar) => {
      const value = figure.byRow ? sales[bar][group] : sales[group][bar]
      const total = figure.bars.length * (barWidth + gap) - gap
      const height = value * 0.13
      return { value, bar, height, x: step * (group + 0.5) - total / 2 + bar * (barWidth + gap), y: base - height }
    })
  )
}
</script>

<template>
  <div class="chart-figure">
    <figure v-for="figure in figures" :key="figure.title">
      <figcaption>{{ figure.title }}<br />{{ figure.note }}</figcaption>
      <div class="grid">
        <span class="corner">店</span>
        <span v-for="(month, m) in months" :key="month" :class="figure.byRow ? 'axis' : ['fill', `c${m}`, 'name']">{{ month }}</span>
        <template v-for="(store, s) in stores" :key="store">
          <span :class="figure.byRow ? ['fill', `c${s}`, 'name', 'row'] : 'axis'">{{ store }}</span>
          <span v-for="(amount, m) in sales[s]" :key="m" :class="['fill', `c${figure.byRow ? s : m}`]">{{ amount }}</span>
        </template>
      </div>
      <div class="arrow" aria-hidden="true">↓</div>
      <svg :viewBox="`0 0 ${width} 176`" role="img" :aria-label="`${figure.title}の棒グラフ。横軸は${figure.groups.join('、')}、棒は${figure.bars.join('、')}`">
        <g v-for="(b, i) in drawBars(figure)" :key="i">
          <path :class="`c${b.bar}`" :d="`M${b.x} ${base}v${4 - b.height}q0 -4 4 -4h${barWidth - 8}q4 0 4 4v${b.height - 4}z`" />
          <text :x="b.x + barWidth / 2" :y="b.y - 5">{{ b.value }}</text>
        </g>
        <line x1="0" :x2="width" :y1="base" :y2="base" />
        <text v-for="(group, g) in figure.groups" :key="group" class="group" :x="(width / figure.groups.length) * (g + 0.5)" :y="base + 19">{{ group }}</text>
      </svg>
      <div class="legend">
        <span v-for="(bar, b) in figure.bars" :key="bar"><i :class="`c${b}`" />{{ bar }}</span>
      </div>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
