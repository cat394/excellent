<!-- 学習コース「グラフ」で、できるグラフを見せる図。Excel のグラフと同じように、暗い表示でも白い紙に描く -->
<script setup lang="ts">
const props = defineProps<{ kind: 'plain' | 'named' | 'months' | 'pie' }>()

const spending = [
  { name: '食費', value: 33180 },
  { name: '光熱費', value: 17060 },
  { name: '趣味', value: 7100 },
  { name: '日用品', value: 4400 },
  { name: '交通費', value: 3020 }
]
const months = [
  { name: '11月', value: 66400, budget: 70000 },
  { name: '12月', value: 84200, budget: 85000 },
  { name: '1月', value: 72300, budget: 70000 },
  { name: '2月', value: 61800, budget: 70000 },
  { name: '3月', value: 69500, budget: 70000 },
  { name: '4月', value: 64760, budget: 70000 }
]
const green = '#316745'
const gold = '#B8860B'
const colors = ['#4472C4', '#ED7D31', '#A5A5A5', '#FFC000', '#5B9BD5']

const isPlain = props.kind === 'plain'
const isMonths = props.kind === 'months'
const isPie = props.kind === 'pie'
const rows = isMonths ? months : spending
const barColor = isPlain ? colors[0] : green
const title = { plain: '', named: '分類ごとの支出', months: '月ごとの支出', pie: '支出の割合' }[props.kind]
const width = isPie ? 320 : 460
const height = 280
const format = (value: number) => value.toLocaleString('en-US')

const tick = isMonths ? 10000 : 5000
const ticks = Array.from({ length: isMonths ? 10 : 8 }, (_, i) => i * tick)
const left = isPlain ? 52 : 74
const right = width - 12
const top = title ? 48 : 20
const base = props.kind === 'named' ? height - 32 : height - 56
const y = (value: number) => base - (value / ticks[ticks.length - 1]) * (base - top)
const step = (right - left) / rows.length
const x = (index: number) => left + step * (index + 0.5)
const barWidth = step * 0.46
const budget = months.map((row, i) => `${x(i)},${y(row.budget)}`).join(' ')

const total = spending.reduce((sum, row) => sum + row.value, 0)
const center = { x: 118, y: 160, r: 78 }
const point = (rate: number, radius: number) => {
  const angle = rate * 2 * Math.PI
  return { x: center.x + radius * Math.sin(angle), y: center.y - radius * Math.cos(angle) }
}
let passed = 0
const slices = spending.map((row, i) => {
  const rate = row.value / total
  const from = point(passed, center.r)
  const to = point(passed + rate, center.r)
  const label = point(passed + rate / 2, center.r + 16)
  passed += rate
  return {
    ...row,
    color: colors[i],
    path: `M${center.x} ${center.y}L${from.x} ${from.y}A${center.r} ${center.r} 0 ${rate > 0.5 ? 1 : 0} 1 ${to.x} ${to.y}Z`,
    label,
    percent: `${Math.round(rate * 100)}%`
  }
})
const description = isPie
  ? slices.map((slice) => `${slice.name} ${slice.percent}`).join('、')
  : rows.map((row) => `${row.name} ${format(row.value)}`).join('、')
</script>

<template>
  <svg :class="['household-chart', { small: isPie }]" :viewBox="`0 0 ${width} ${height}`" role="img" :aria-label="`${title || '金額の棒グラフ'}。${description}`">
    <text v-if="title" class="title" :x="width / 2" y="28">{{ title }}</text>
    <template v-if="isPie">
      <path v-for="slice in slices" :key="slice.name" :d="slice.path" :fill="slice.color" />
      <text v-for="slice in slices" :key="slice.name" :x="slice.label.x" :y="slice.label.y + 4">{{ slice.percent }}</text>
      <g v-for="(slice, i) in slices" :key="slice.name">
        <rect x="236" :y="106 + i * 24" width="10" height="10" :fill="slice.color" />
        <text class="start" x="252" :y="115 + i * 24">{{ slice.name }}</text>
      </g>
    </template>
    <template v-else>
      <text v-if="!isPlain" :transform="`rotate(-90 18 ${(top + base) / 2})`" x="18" :y="(top + base) / 2">円</text>
      <g v-for="value in ticks" :key="value">
        <line :x1="left" :x2="right" :y1="y(value)" :y2="y(value)" />
        <text class="end" :x="left - 8" :y="y(value) + 4">{{ format(value) }}</text>
      </g>
      <g v-for="(row, i) in rows" :key="row.name">
        <rect :x="x(i) - barWidth / 2" :y="y(row.value)" :width="barWidth" :height="base - y(row.value)" :fill="barColor" />
        <text v-if="kind === 'named'" :x="x(i)" :y="y(row.value) - 6">{{ format(row.value) }}</text>
        <text :x="x(i)" :y="base + 18">{{ row.name }}</text>
      </g>
      <polyline v-if="isMonths" :points="budget" :stroke="gold" />
      <g v-if="kind !== 'named'" :transform="`translate(${width / 2 - (isMonths ? 60 : 22)} ${height - 14})`">
        <rect x="0" y="-9" width="10" height="10" :fill="barColor" />
        <text class="start" x="16" y="0">{{ isMonths ? '合計' : '金額' }}</text>
        <template v-if="isMonths">
          <polyline points="66,-4 86,-4" :stroke="gold" />
          <text class="start" x="92" y="0">予算</text>
        </template>
      </g>
    </template>
  </svg>
</template>

<style scoped>
.household-chart {
  display: block;
  width: 100%;
  max-width: 460px;
  margin: 24px 0;
  border: 1px solid #d9d9d9;
  background: #fff;
}
.household-chart.small {
  max-width: 320px;
}
text {
  fill: #404040;
  font-size: 12px;
  text-anchor: middle;
}
text.title {
  font-size: 16px;
}
text.start {
  text-anchor: start;
}
text.end {
  text-anchor: end;
}
line {
  stroke: #e3e3e3;
}
path {
  stroke: #fff;
  stroke-width: 1.5;
}
polyline {
  fill: none;
  stroke-width: 2.5;
}
</style>
