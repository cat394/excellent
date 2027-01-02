<!-- <chart> のページの最初の図。元の表と、できるグラフを、同じ色で見せる -->
<script setup lang="ts">
const names = ['data1', 'data2']
const rows = [
  { item: 'item1', values: [10, 20] },
  { item: 'item2', values: [20, 10] },
  { item: 'item3', values: [30, 15] }
]
const ticks = [0, 10, 20, 30]
const width = 320
const left = 44
const base = 156
const unit = 3.8
const barWidth = 28
const step = (width - left) / rows.length
const bars = rows.flatMap((row, r) =>
  row.values.map((value, c) => ({ c, x: left + step * (r + 0.5) + (c - 1) * (barWidth + 2) + 1, height: value * unit }))
)
</script>

<template>
  <div class="chart-figure">
    <figure>
      <figcaption>{{ '<table name="table1">' }}</figcaption>
      <div class="grid three">
        <span class="place" />
        <span v-for="letter in 'ABC'" :key="letter" class="place">{{ letter }}</span>
        <span class="place">3</span>
        <span class="corner">item</span>
        <span v-for="(name, n) in names" :key="name" :class="['fill', 'name', `c${n}`]">{{ name }}</span>
        <template v-for="(row, r) in rows" :key="row.item">
          <span class="place">{{ r + 4 }}</span>
          <span class="axis">{{ row.item }}</span>
          <span v-for="(value, c) in row.values" :key="c" :class="['fill', `c${c}`]">{{ value }}</span>
        </template>
      </div>
      <div class="arrow" aria-hidden="true">↓</div>
      <svg :viewBox="`0 0 ${width} 180`" role="img" aria-label="item1 から item3 ごとに、data1 と data2 の棒を並べたグラフ。タイトルは title1、目盛りの単位は unit1">
        <text class="unit" :x="width / 2" y="16">title1</text>
        <text class="left" x="0" y="34">unit1</text>
        <g v-for="tick in ticks" :key="tick">
          <line :x1="left" :x2="width" :y1="base - tick * unit" :y2="base - tick * unit" :opacity="tick ? 0.3 : 1" />
          <text class="right" :x="left - 8" :y="base - tick * unit + 4">{{ tick }}</text>
        </g>
        <rect v-for="(b, i) in bars" :key="i" :class="`c${b.c}`" :x="b.x" :y="base - b.height" :width="barWidth" :height="b.height" rx="2" />
        <text v-for="(row, r) in rows" :key="row.item" class="group" :x="left + step * (r + 0.5)" :y="base + 19">{{ row.item }}</text>
      </svg>
      <div class="legend">
        <span v-for="(name, n) in names" :key="name"><i :class="`c${n}`" />{{ name }}</span>
      </div>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
