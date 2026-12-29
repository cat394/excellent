<!-- 同じ表を、列ごとに読んだときと、行ごとに読んだときの図。表のセルと、そのセルから立つ棒を、同じ色にする -->
<script setup lang="ts">
const months = ['4月', '5月', '6月']
const stores = ['東京店', '大阪店']
const sales = [
  [820, 860, 910],
  [510, 530, 560]
]
const figures = [
  { byRow: false, title: '書かない（列ごと）', groups: stores, bars: months },
  { byRow: true, title: 'transposed="true"（行ごと）', groups: months, bars: stores }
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
  <div class="read-direction">
    <figure v-for="figure in figures" :key="figure.title">
      <figcaption>{{ figure.title }}</figcaption>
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

<style scoped>
.read-direction {
  --c0: #2a78d6;
  --c1: #eb6834;
  --c2: #1baf7a;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
  gap: 32px;
  margin: 24px 0;
}
.dark .read-direction {
  --c0: #3987e5;
  --c1: #d95926;
  --c2: #199e70;
}
.c0 { --c: var(--c0); }
.c1 { --c: var(--c1); }
.c2 { --c: var(--c2); }
figure {
  margin: 0;
  font-size: 14px;
}
figcaption {
  margin-bottom: 12px;
  font-weight: 500;
}
.grid {
  display: grid;
  grid-template-columns: 1.3fr 1fr 1fr 1fr;
  gap: 1px;
  border: 1px solid var(--vp-c-divider);
  background: var(--vp-c-divider);
}
.grid span {
  padding: 4px 8px;
  background: var(--vp-c-bg);
  text-align: center;
}
.grid .fill {
  background: color-mix(in srgb, var(--c) 28%, var(--vp-c-bg));
}
.grid .name {
  box-shadow: inset 0 3px var(--c);
  font-weight: 500;
}
.grid .row {
  box-shadow: inset 3px 0 var(--c);
}
.grid .axis {
  text-decoration: underline;
  text-underline-offset: 4px;
}
.corner {
  color: var(--vp-c-text-3);
}
.arrow {
  margin: 8px 0;
  color: var(--vp-c-text-3);
  text-align: center;
}
svg {
  display: block;
  width: 100%;
  max-width: 400px;
  margin: 0 auto;
}
path {
  fill: var(--c);
}
line {
  stroke: var(--vp-c-text-3);
}
text {
  fill: var(--vp-c-text-2);
  font-size: 11px;
  text-anchor: middle;
}
text.group {
  fill: var(--vp-c-text-1);
  font-size: 13px;
  text-decoration: underline;
  text-underline-offset: 4px;
}
.legend {
  display: flex;
  justify-content: center;
  gap: 16px;
  margin-top: 8px;
}
.legend i {
  display: inline-block;
  width: 10px;
  height: 10px;
  margin-right: 6px;
  border-radius: 2px;
  background: var(--c);
}
</style>
