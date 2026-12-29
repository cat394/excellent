<!-- 1つ目の目盛りが左、2つ目の目盛りが右に出る図。表の列、棒や線、目盛りを、同じ色にする -->
<script setup lang="ts">
const rows = [
  { month: '4月', sales: 400, rate: 25 },
  { month: '5月', sales: 420, rate: 20 },
  { month: '6月', sales: 450, rate: 30 },
  { month: '7月', sales: 500, rate: 20 }
]
const left = 52
const right = 348
const base = 176
const top = 32
const step = (right - left) / rows.length
const x = (index: number) => left + step * (index + 0.5)
// 目盛りの一番上は、600万円と 30%
const salesY = (value: number) => base - ((base - top) * value) / 600
const rateY = (value: number) => base - ((base - top) * value) / 30
const ticks = [0, 1, 2, 3]
</script>

<template>
  <div class="chart-figure">
    <figure>
      <figcaption>表</figcaption>
      <div class="grid three">
        <span class="corner">月</span><span class="fill c0 name">売上</span><span class="fill c1 name">利益率</span>
        <template v-for="row in rows" :key="row.month">
          <span class="axis">{{ row.month }}</span><span class="fill c0">{{ row.sales }}</span><span class="fill c1">{{ row.rate }}%</span>
        </template>
      </div>
    </figure>
    <figure>
      <figcaption>グラフ</figcaption>
      <svg viewBox="0 0 400 200" role="img" aria-label="売上の棒と、利益率の折れ線を重ねたグラフ。左の目盛りが万円、右の目盛りが利益率">
        <text class="unit left" x="4" y="14">1つ目：万円</text>
        <text class="unit right" x="396" y="14">2つ目：利益率</text>
        <g v-for="tick in ticks" :key="tick">
          <text class="right" :x="left - 8" :y="salesY(tick * 200) + 4">{{ tick * 200 }}</text>
          <text class="left" :x="right + 8" :y="rateY(tick * 10) + 4">{{ tick * 10 }}%</text>
        </g>
        <path v-for="(row, r) in rows" :key="row.month" class="c0" :d="`M${x(r) - 18} ${base}V${salesY(row.sales) + 4}q0 -4 4 -4h28q4 0 4 4V${base}z`" />
        <polyline class="c1" :points="rows.map((row, r) => `${x(r)},${rateY(row.rate)}`).join(' ')" />
        <circle v-for="(row, r) in rows" :key="row.month" class="c1" :cx="x(r)" :cy="rateY(row.rate)" r="5" />
        <line :x1="left" :x2="right" :y1="base" :y2="base" />
        <line class="axis-line c0" :x1="left" :x2="left" :y1="top" :y2="base" />
        <line class="axis-line c1" :x1="right" :x2="right" :y1="top" :y2="base" />
        <text v-for="(row, r) in rows" :key="row.month" class="group" :x="x(r)" :y="base + 18">{{ row.month }}</text>
      </svg>
      <div class="legend"><span><i class="c0" />売上</span><span><i class="c1" />利益率</span></div>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
