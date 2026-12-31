# type

セルに入る値の種類を決めます。`<cell>`、`<th>`、`<td>` に書けます。

```xml
<sheet name="sheet1">
  <cell address="A1" type="number">10</cell>
  <cell address="A2" type="number">20</cell>
  <cell address="A3" type="formula">=SUM(A1:A2)</cell>
</sheet>
```

| 値 | セルに入るもの |
|---|---|
| （書かない） | Excel に手で入力したときと同じ。`1200` は数値、`1-2` は日付になる。ただし、`=` で始まるものは文字になる |
| `text` | 文字。`0012` や `1-2` を、そのまま残す |
| `number` | 数値 |
| `date` | 日付 |
| [`formula`](#formula) | Excel の式。番地は `A1` の形 |
| [`formula-r1c1`](/attributes/formula-r1c1) | Excel の式。番地は、自分のセルから何行・何列離れているか |

シートの `type` は [`<sheet>`](/tags/sheet#chart)、グラフの軸の `type` は [`<axis>`](/tags/axis)、グラフの数字の `type` は [`<label>`](/tags/label)、渡す値の `type` は [`<param>`](/tags/param#type)、入力規則の `type` は [`<rule>`](/tags/rule#type) を参照してください。

## formula {#formula}

Excel の式です。あとから Excel で値を直しても、計算し直されます。関数は、英語の名前で書きます。

式の中の `<` と `&` は、書き方が変わります。XML では、`<` はタグの始まり、`&` は `&lt;` のような書き方の始まりだからです。`>` は、そのまま書けます。

| 式 | 書き方 |
|---|---|
| `=IF(A1<10,"a","b")` | `=IF(A1&lt;10,"a","b")` |
| `=IF(A1<>"",A1,0)` | `=IF(A1&lt;>"",A1,0)` |
| `=A1&"a"` | `=A1&amp;"a"` |

## メモ

- `number` と `date` では、空の値は空のセルになります。
- 数値や日付として読めないときは、文字のまま入れて、ログに残します。
- 表にない `type` を書くと、書かないときと同じにして、ログに残します。
