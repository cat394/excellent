<!-- <chart> のページの最初の図。元の表と、できるグラフを、同じ色で見せる -->
<script setup lang="ts">
const names = ['売上', '経費']
const rows = [
  { month: '4月', values: [400, 300] },
  { month: '5月', values: [420, 336] },
  { month: '6月', values: [480, 350] }
]
const ticks = [0, 200, 400]
const width = 320
const left = 44
const base = 156
const unit = 0.25
const barWidth = 28
const step = (width - left) / rows.length
const bars = rows.flatMap((row, r) =>
  row.values.map((value, c) => ({ c, x: left + step * (r + 0.5) + (c - 1) * (barWidth + 2) + 1, height: value * unit }))
)
</script>

<template>
  <div class="chart-figure">
    <figure>
      <figcaption>{{ '<table name="sales">' }}</figcaption>
      <div class="grid three">
        <span class="corner">月</span>
        <span v-for="(name, n) in names" :key="name" :class="['fill', 'name', `c${n}`]">{{ name }}</span>
        <template v-for="row in rows" :key="row.month">
          <span class="axis">{{ row.month }}</span>
          <span v-for="(value, c) in row.values" :key="c" :class="['fill', `c${c}`]">{{ value }}</span>
        </template>
      </div>
      <div class="arrow" aria-hidden="true">↓</div>
      <svg :viewBox="`0 0 ${width} 180`" role="img" aria-label="月ごとに、売上と経費の棒を並べたグラフ。題名は「売上と経費」、目盛りの単位は万円">
        <text class="unit" :x="width / 2" y="16">売上と経費</text>
        <text class="left" x="0" y="34">万円</text>
        <g v-for="tick in ticks" :key="tick">
          <line :x1="left" :x2="width" :y1="base - tick * unit" :y2="base - tick * unit" :opacity="tick ? 0.3 : 1" />
          <text class="right" :x="left - 8" :y="base - tick * unit + 4">{{ tick }}</text>
        </g>
        <rect v-for="(b, i) in bars" :key="i" :class="`c${b.c}`" :x="b.x" :y="base - b.height" :width="barWidth" :height="b.height" rx="2" />
        <text v-for="(row, r) in rows" :key="row.month" class="group" :x="left + step * (r + 0.5)" :y="base + 19">{{ row.month }}</text>
      </svg>
      <div class="legend">
        <span v-for="(name, n) in names" :key="name"><i :class="`c${n}`" />{{ name }}</span>
      </div>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
