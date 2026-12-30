<!-- 数字を、棒と円の中に出したときと、外に出したときの図 -->
<script setup lang="ts">
const bars = [
  { name: 'item1', value: 400 },
  { name: 'item2', value: 420 },
  { name: 'item3', value: 450 }
]
const percents = [72, 24, 4]
const figures = [
  { inside: true, title: 'position="inside"', note: '中' },
  { inside: false, title: 'position="outside"', note: '外' }
]
const base = 130
const center = { x: 246, y: 76 }
const radius = 54

// 円の真上から時計回りに percent だけ進んだ所の、中心から distance の点
function point(percent: number, distance: number) {
  const angle = (percent / 100) * 2 * Math.PI
  return { x: center.x + distance * Math.sin(angle), y: center.y - distance * Math.cos(angle) }
}
const slices = percents.map((percent, p) => {
  const from = percents.slice(0, p).reduce((sum, value) => sum + value, 0)
  const a = point(from, radius)
  const b = point(from + percent, radius)
  return { percent, middle: from + percent / 2, d: `M${center.x} ${center.y}L${a.x} ${a.y}A${radius} ${radius} 0 ${percent > 50 ? 1 : 0} 1 ${b.x} ${b.y}z` }
})
</script>

<template>
  <div class="chart-figure">
    <figure v-for="figure in figures" :key="figure.title">
      <figcaption>{{ figure.title }}（{{ figure.note }}）</figcaption>
      <svg viewBox="0 0 320 152" role="img" :aria-label="`棒グラフと円グラフの数字を、${figure.note}に出した図`">
        <g v-for="(bar, b) in bars" :key="bar.name">
          <rect class="c0" :x="8 + b * 50" :y="base - bar.value * 0.24" width="40" :height="bar.value * 0.24" rx="2" />
          <text :class="['number', { inside: figure.inside }]" :x="28 + b * 50" :y="base - bar.value * 0.24 + (figure.inside ? 17 : -6)">{{ bar.value }}</text>
          <text class="group" :x="28 + b * 50" :y="base + 18">{{ bar.name }}</text>
        </g>
        <line x1="0" x2="156" :y1="base" :y2="base" />
        <path v-for="(slice, s) in slices" :key="s" :class="['slice', `c${s}`]" :d="slice.d" />
        <text
          v-for="slice in slices"
          :key="slice.percent"
          :class="['number', { inside: figure.inside }]"
          :x="point(slice.middle, figure.inside ? radius - 14 : radius + 14).x"
          :y="point(slice.middle, figure.inside ? radius - 14 : radius + 14).y + 4"
        >{{ slice.percent }}%</text>
      </svg>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
