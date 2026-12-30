<!-- 表の1行がオブジェクト、行の並びがリストになる図。表のセルと、そのセルになる値を、同じ色にする -->
<script setup lang="ts">
const props = defineProps<{ kind: 'object' | 'list' }>()
const headers = ['買う物', '値段', '数']
const items = [
  { name: '豆腐', price: 90, amount: 3 },
  { name: '鮭（1切れ）', price: 220, amount: 5 },
  { name: '菜の花', price: 180, amount: 2 },
  { name: '卵（10個）', price: 280, amount: 1 },
  { name: 'ねぎ', price: 120, amount: 1 }
]
const isList = props.kind === 'list'
const rows = (isList ? items : items.slice(0, 1)).map((item) => ({
  cells: [item.name, `${item.price}円`, item.amount],
  pairs: [`name: '${item.name}'`, `price: ${item.price}`, `amount: ${item.amount}`]
}))
const label = isList
  ? '表の5つの行が、0番から4番までの5つのオブジェクトになり、リストに同じ順に並ぶ図'
  : "表の豆腐の行の、買う物、値段、数のセルが、オブジェクトの name、price、amount の値になる図"
</script>

<template>
  <div class="chart-figure rows-figure">
    <figure role="img" :aria-label="label">
      <figcaption>{{ isList ? '表の行' : '表の1行' }}</figcaption>
      <div class="cells" :class="{ numbered: isList }">
        <span v-if="isList" />
        <span v-for="(header, h) in headers" :key="header" :class="['fill', 'head', `c${h}`]">{{ header }}</span>
        <template v-for="(row, r) in rows" :key="r">
          <span v-if="isList" class="index">{{ r }}</span>
          <span v-for="(cell, c) in row.cells" :key="c" :class="['fill', `c${c}`]">{{ cell }}</span>
        </template>
      </div>
      <div class="arrow">↓</div>
      <figcaption>{{ isList ? 'リスト' : 'オブジェクト' }}</figcaption>
      <div class="code">
        <div v-if="isList"><span class="index" />[</div>
        <div v-for="(row, r) in rows" :key="r">
          <span v-if="isList" class="index">{{ r }}</span>{{ '{' }}<template v-for="(pair, p) in row.pairs" :key="p"><span :class="['fill', `c${p}`]">{{ pair }}</span>{{ p < 2 ? ', ' : '' }}</template>{{ '}' }}{{ r < rows.length - 1 ? ',' : '' }}
        </div>
        <div v-if="isList"><span class="index" />]</div>
      </div>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
<style scoped>
.rows-figure figure {
  max-width: 460px;
}
.cells {
  display: grid;
  grid-template-columns: 2fr 1fr 1fr;
  gap: 2px;
}
.cells.numbered {
  grid-template-columns: 28px 2fr 1fr 1fr;
}
.cells span {
  padding: 4px 8px;
  text-align: center;
}
.fill {
  background: color-mix(in srgb, var(--c) 22%, var(--vp-c-bg));
}
.cells .head {
  box-shadow: inset 0 3px var(--c);
  font-weight: 500;
}
.rows-figure .index {
  display: inline-block;
  width: 28px;
  padding: 4px 0;
  font-weight: 500;
  text-align: center;
}
.code {
  overflow-x: auto;
  font-family: var(--vp-font-family-mono);
  font-size: 13px;
  line-height: 2;
  white-space: pre;
}
.code .fill {
  padding: 3px 4px;
  border-radius: 2px;
}
@media (max-width: 480px) {
  .code {
    font-size: 11px;
  }
}
</style>
