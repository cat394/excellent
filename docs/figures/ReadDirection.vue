<!-- 同じ表を、列ごとに読んだときと、行ごとに読んだときの図。表のセルと、そのセルから立つ棒を、同じ色にする -->
<script setup lang="ts">
const headers = ['data1', 'data2', 'data3']
const items = ['item1', 'item2']
const values = [
  [20, 25, 30],
  [10, 15, 5]
]
const figures = [
  { byRow: false, title: 'transposed="false"（書かないとき）', note: '列ごとに読む', groups: items, bars: headers },
  { byRow: true, title: 'transposed="true"', note: '行ごとに読む', groups: headers, bars: items }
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
      const value = figure.byRow ? values[bar][group] : values[group][bar]
      const total = figure.bars.length * (barWidth + gap) - gap
      const height = value * 4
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
        <span class="place" />
        <span v-for="letter in 'ABCD'" :key="letter" class="place">{{ letter }}</span>
        <span class="place">3</span>
        <span class="corner">item</span>
        <span v-for="(header, m) in headers" :key="header" :class="figure.byRow ? 'axis' : ['fill', `c${m}`, 'name']">{{ header }}</span>
        <template v-for="(item, s) in items" :key="item">
          <span class="place">{{ s + 4 }}</span>
          <span :class="figure.byRow ? ['fill', `c${s}`, 'name', 'row'] : 'axis'">{{ item }}</span>
          <span v-for="(amount, m) in values[s]" :key="m" :class="['fill', `c${figure.byRow ? s : m}`]">{{ amount }}</span>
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
