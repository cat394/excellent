<!-- 横棒の並びが、reversed で表と同じになる図。表の1行目を追えるように、1行目だけに色を付ける -->
<script setup lang="ts">
const rows = [
  { name: 'item1', count: 60 },
  { name: 'item2', count: 45 },
  { name: 'item3', count: 30 },
  { name: 'item4', count: 20 }
]
const figures = [
  { title: 'reversed="false"（書かないとき）', note: '表と上下が逆', bars: [...rows].reverse() },
  { title: 'reversed="true"', note: '表と同じ並び', bars: rows }
]
const left = 56
</script>

<template>
  <div class="chart-figure">
    <figure v-for="figure in figures" :key="figure.title">
      <figcaption>{{ figure.title }}<br />{{ figure.note }}</figcaption>
      <div class="grid two">
        <span class="corner">item</span><span class="corner">data1</span>
        <template v-for="(row, r) in rows" :key="row.name">
          <span :class="r === 0 ? ['fill', 'c0', 'name', 'row'] : ''">{{ row.name }}</span>
          <span :class="r === 0 ? ['fill', 'c0'] : ''">{{ row.count }}</span>
        </template>
      </div>
      <div class="arrow" aria-hidden="true">↓</div>
      <svg viewBox="0 0 320 136" role="img" :aria-label="`${figure.title}の横棒グラフ。上から${figure.bars.map((b) => b.name).join('、')}`">
        <g v-for="(bar, b) in figure.bars" :key="bar.name">
          <text class="group right" :x="left - 8" :y="b * 32 + 23">{{ bar.name }}</text>
          <path :class="bar === rows[0] ? 'c0' : 'rest'" :d="`M${left} ${b * 32 + 8}h${bar.count * 3.2 - 4}q4 0 4 4v12q0 4 -4 4h${4 - bar.count * 3.2}z`" />
          <text class="left" :x="left + bar.count * 3.2 + 6" :y="b * 32 + 22">{{ bar.count }}</text>
        </g>
        <line :x1="left" :x2="left" y1="2" y2="134" />
      </svg>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
