<!-- 並べた棒と、積み上げた棒の図。表の列と棒を、同じ色にする -->
<script setup lang="ts">
const names = ['data1', 'data2', 'data3']
const rows = [
  { item: 'item1', costs: [12, 9, 4] },
  { item: 'item2', costs: [10, 8, 4] },
  { item: 'item3', costs: [8, 6, 4] }
]
const figures = [
  { stacked: false, title: 'stacked="false"（書かないとき）', note: '列ごとに比べる' },
  { stacked: true, title: 'stacked="true"', note: '合計も比べる' }
]
const width = 320
const base = 150
const gap = 2
const step = width / rows.length

function drawBars(stacked: boolean) {
  const barWidth = stacked ? 44 : 26
  const unit = stacked ? 5 : 10
  return rows.flatMap((row, r) => {
    const center = step * (r + 0.5)
    let bottom = base
    return row.costs.map((cost, c) => {
      const height = cost * unit
      const x = stacked ? center - barWidth / 2 : center + (c - 1.5) * (barWidth + gap) + gap / 2
      const y = bottom - height
      if (stacked) bottom = y
      // 積み上げた棒の間は、下に2の隙間を空ける
      return { cost, c, x, y, width: barWidth, height: stacked && c > 0 ? height - gap : height }
    })
  })
}
</script>

<template>
  <div class="chart-figure">
    <figure v-for="figure in figures" :key="figure.title">
      <figcaption>{{ figure.title }}<br />{{ figure.note }}</figcaption>
      <div class="grid">
        <span class="corner">item</span>
        <span v-for="(name, n) in names" :key="name" :class="['fill', 'name', `c${n}`]">{{ name }}</span>
        <template v-for="row in rows" :key="row.item">
          <span class="axis">{{ row.item }}</span>
          <span v-for="(cost, c) in row.costs" :key="c" :class="['fill', `c${c}`]">{{ cost }}</span>
        </template>
      </div>
      <div class="arrow" aria-hidden="true">↓</div>
      <svg :viewBox="`0 0 ${width} 176`" role="img" :aria-label="figure.stacked ? 'item ごとに、data1、data2、data3 を1本に積み上げた棒グラフ' : 'item ごとに、data1、data2、data3 の棒を並べたグラフ'">
        <g v-for="(b, i) in drawBars(figure.stacked)" :key="i">
          <rect :class="`c${b.c}`" :x="b.x" :y="b.y" :width="b.width" :height="b.height" rx="2" />
          <text :class="{ inside: figure.stacked }" :x="b.x + b.width / 2" :y="figure.stacked ? b.y + b.height / 2 + 4 : b.y - 5">{{ b.cost }}</text>
        </g>
        <line x1="0" :x2="width" :y1="base" :y2="base" />
        <text v-for="(row, r) in rows" :key="row.item" class="group" :x="step * (r + 0.5)" :y="base + 19">{{ row.item }}</text>
      </svg>
      <div class="legend">
        <span v-for="(name, n) in names" :key="name"><i :class="`c${n}`" />{{ name }}</span>
      </div>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
