# formula-r1c1

自分のセルから、何行・何列離れているかで番地を書く、Excel の式です。`{{#each}}` でくり返す行のように、番地が決まらないときに使います。`<cell>`、`<th>`、`<td>` の [`type`](/attributes/type) に書きます。

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr>
      <td type="number">2</td>
      <td type="number">3</td>
      <!-- 2つ左 × 1つ左 -->
      <td type="formula-r1c1">=RC[-2]*RC[-1]</td>
    </tr>
  </table>
</sheet>
```

| 書き方 | 指すセル |
|---|---|
| `RC[-1]` | 同じ行の、1つ左 |
| `R[-1]C` | 1つ上の行の、同じ列 |
| `R4C` | 4行目の、同じ列 |
| `RC4` | 同じ行の、4列目（D 列） |
| `R1C1` | A1（`$A$1`） |

`[ ]` の中は、離れている数です。上と左は、マイナスで書きます。`[ ]` のない数は、行や列の番号です。

| 計算 | 式 |
|---|---|
| 2つ左 × 1つ左 | `=RC[-2]*RC[-1]` |
| 4行目から、1つ上までの合計 | `=SUM(R4C:R[-1]C)` |

## メモ

- Excel で開くと、`=A1*B1` のような、ふつうの式で表示されます。
- 式の中の `<` と `&` の書き方は、[`formula`](/attributes/type#formula) と同じです。
- 条件付き書式では、属性として書きます。[`<highlight>`](/tags/highlight#formula) を参照してください。

> [!WARNING] 注意
> `=B4*C4` のような番地は書けません。`#NAME?` になるか、別のセルを指します。
