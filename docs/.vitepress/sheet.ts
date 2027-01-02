import type { MarkdownRenderer } from 'vitepress'

// ```sheet 3 と書いた所を、列の A、B、C と行の番号が付いた、Excel のシートに似せた表にする
// 数字は、1行目に出す行の番号。その後ろに書いた文は、表の説明になる
//   | 名前 | 数 |  セルの並び。1つ目の行と、`-` のすぐ下の行は、表の見出しになる
//   文字          横につなげた1つのセル。シートの1行目なら、タイトルになる
//   -             空の行
export function renderSheet(md: MarkdownRenderer, info: string, content: string): string {
  const [, start, caption] = info.match(/^sheet (\d+) ?(.*)$/)!
  const lines = content.trimEnd().split('\n')
  const split = (line: string) => line.slice(1, -1).split('|').map((cell) => cell.trim())
  const size = Math.max(...lines.filter((line) => line.startsWith('|')).map((line) => split(line).length))
  // 数は、Excel と同じように右に寄せる。単位のない数と「済」は、中央にそろえる
  const align = (text: string) =>
    /^[\d,]+(円|分)$|^\d+\/\d+\(.\)$/.test(text) ? ' class="number"' : /^(\d+|済)$/.test(text) ? ' class="center"' : ''

  const rows = lines.map((line, i) => {
    const number = Number(start) + i
    const isHead = line.startsWith('|') && !lines[i - 1]?.startsWith('|')
    const name = isHead ? 'head' : line.startsWith('|') || line === '-' ? '' : number === 1 ? 'title' : line.startsWith('<img') ? '' : 'center'
    const cells = line.startsWith('|')
      ? Array.from({ length: size }, (_, c) => split(line)[c] ?? '').map((cell) => {
          const text = cell.replace(/<[^>]*>|&#8288;|[*~]/g, '')
          return `<td${align(text)}>${md.renderInline(cell)}</td>`
        })
      : line === '-'
        ? Array(size).fill('<td></td>')
        : [`<td colspan="${size}">${md.renderInline(line)}</td>`]
    return `<tr${name && ` class="${name}"`}><th scope="row">${number}</th>${cells.join('')}</tr>`
  })
  const letters = Array.from({ length: size }, (_, c) => `<th scope="col">${String.fromCharCode(65 + c)}</th>`).join('')
  const title = caption ? `<figcaption>${md.renderInline(caption)}</figcaption>` : ''
  return `<figure class="sheet">${title}<table><thead><tr><td></td>${letters}</tr></thead><tbody>${rows.join('')}</tbody></table></figure>\n`
}
