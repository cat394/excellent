<!-- 1つ目の目盛りが左、2つ目の目盛りが右に出る図。表の列、棒や線、目盛りを、同じ色にする -->
<script setup lang="ts">
const rows = [
  { item: 'item1', data1: 400, data2: 25 },
  { item: 'item2', data1: 420, data2: 20 },
  { item: 'item3', data1: 450, data2: 30 },
  { item: 'item4', data1: 500, data2: 20 }
]
const left = 52
const right = 348
const base = 176
const top = 32
const step = (right - left) / rows.length
const x = (index: number) => left + step * (index + 0.5)
// 目盛りの一番上は、600 と 30%
const data1Y = (value: number) => base - ((base - top) * value) / 600
const data2Y = (value: number) => base - ((base - top) * value) / 30
const ticks = [0, 1, 2, 3]
</script>

<template>
  <div class="chart-figure">
    <figure>
      <figcaption>表</figcaption>
      <div class="grid three">
        <span class="corner">item</span><span class="fill c0 name">data1</span><span class="fill c1 name">data2</span>
        <template v-for="row in rows" :key="row.item">
          <span class="axis">{{ row.item }}</span><span class="fill c0">{{ row.data1 }}</span><span class="fill c1">{{ row.data2 }}%</span>
        </template>
      </div>
    </figure>
    <figure>
      <figcaption>グラフ</figcaption>
      <svg viewBox="0 0 400 200" role="img" aria-label="data1 の棒と、data2 の折れ線を重ねたグラフ。左の目盛りが unit1、右の目盛りが unit2">
        <text class="unit left" x="4" y="14">1つ目：unit1</text>
        <text class="unit right" x="396" y="14">2つ目：unit2</text>
        <g v-for="tick in ticks" :key="tick">
          <text class="right" :x="left - 8" :y="data1Y(tick * 200) + 4">{{ tick * 200 }}</text>
          <text class="left" :x="right + 8" :y="data2Y(tick * 10) + 4">{{ tick * 10 }}%</text>
        </g>
        <path v-for="(row, r) in rows" :key="row.item" class="c0" :d="`M${x(r) - 18} ${base}V${data1Y(row.data1) + 4}q0 -4 4 -4h28q4 0 4 4V${base}z`" />
        <polyline class="c1" :points="rows.map((row, r) => `${x(r)},${data2Y(row.data2)}`).join(' ')" />
        <circle v-for="(row, r) in rows" :key="row.item" class="c1" :cx="x(r)" :cy="data2Y(row.data2)" r="5" />
        <line :x1="left" :x2="right" :y1="base" :y2="base" />
        <line class="axis-line c0" :x1="left" :x2="left" :y1="top" :y2="base" />
        <line class="axis-line c1" :x1="right" :x2="right" :y1="top" :y2="base" />
        <text v-for="(row, r) in rows" :key="row.item" class="group" :x="x(r)" :y="base + 18">{{ row.item }}</text>
      </svg>
      <div class="legend"><span><i class="c0" />data1</span><span><i class="c1" />data2</span></div>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
