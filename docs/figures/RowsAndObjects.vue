<!-- 表の1行がオブジェクト、行の並びが配列になる図。表のセルと、そのセルになる値を、同じ色にする -->
<script setup lang="ts">
const props = defineProps<{ subject: 'dishes' | 'items'; kind: 'object' | 'array' }>()
// 1列は、[見出し, キー, 表での見せ方, 配列に並べる値] の順
const subjects = {
  dishes: {
    first: 'ごはん',
    columns: [
      ['絵', 'picture', (v: string) => ({ gohan: 'ごはん', misoshiru: '味噌汁', yakizake: '焼き鮭' })[v.slice(7, -4)] + 'の絵', ['images/gohan.png', 'images/misoshiru.png', 'images/yakizake.png']],
      ['料理', 'name', (v: string) => v, ['ごはん', '豆腐の味噌汁', '焼き鮭']],
      ['時間', 'minutes', (v: number) => `${v}分`, [60, 15, 20]]
    ]
  },
  items: {
    first: '豆腐',
    columns: [
      ['買う物', 'name', (v: string) => v, ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']],
      ['値段', 'price', (v: number) => `${v}円`, [90, 220, 180, 280, 120]],
      ['数', 'amount', (v: number) => v, [3, 5, 2, 1, 1]]
    ]
  }
}
const { first, columns } = subjects[props.subject]
const headers = columns.map(([header]) => header)
const keys = columns.map(([, key]) => key)
const isArray = props.kind === 'array'
const all = columns[0][3].map((_, r) => ({
  cells: columns.map(([, , show, values]) => show(values[r])),
  pairs: columns.map(([, key, , values]) => `${key}: ${typeof values[r] === 'string' ? `'${values[r]}'` : values[r]}`)
}))
const rows = isArray ? all : all.slice(0, 1)
const label = isArray
  ? `表の${rows.length}つの行が、0番から${rows.length - 1}番までの${rows.length}つのオブジェクトになり、配列に同じ順に並ぶ図`
  : `表の${first}の行の、${headers.join('、')}のセルが、オブジェクトの ${keys.join('、')} の値になる図`
</script>

<template>
  <div class="chart-figure rows-figure">
    <figure role="img" :aria-label="label">
      <figcaption>{{ isArray ? '表の行' : '表の1行' }}</figcaption>
      <div class="cells" :class="{ numbered: isArray }">
        <span v-if="isArray" />
        <span v-for="(header, h) in headers" :key="header" :class="['fill', 'head', `c${h}`]">{{ header }}</span>
        <template v-for="(row, r) in rows" :key="r">
          <span v-if="isArray" class="index">{{ r }}</span>
          <span v-for="(cell, c) in row.cells" :key="c" :class="['fill', `c${c}`]">{{ cell }}</span>
        </template>
      </div>
      <div class="arrow">↓</div>
      <figcaption>{{ isArray ? '配列' : 'オブジェクト' }}</figcaption>
      <div class="code">
        <div v-if="isArray"><span class="index" />[</div>
        <div v-for="(row, r) in rows" :key="r">
          <span v-if="isArray" class="index">{{ r }}</span>{{ '{' }}<template v-for="(pair, p) in row.pairs" :key="p"><span :class="['fill', `c${p}`]">{{ pair }}</span>{{ p < 2 ? ', ' : '' }}</template>{{ '}' }}{{ r < rows.length - 1 ? ',' : '' }}
        </div>
        <div v-if="isArray"><span class="index" />]</div>
      </div>
    </figure>
  </div>
</template>

<style src="./figure.css"></style>
<style scoped>
.rows-figure figure {
  max-width: 620px;
}
.cells {
  display: grid;
  grid-template-columns: 3fr 3fr 2fr;
  gap: 2px;
}
.cells.numbered {
  grid-template-columns: 28px 3fr 3fr 2fr;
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
