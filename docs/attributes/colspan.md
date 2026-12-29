# colspan、rowspan

セルを結合します。`<cell>`、`<th>`、`<td>` に書けます。

```xml
<cell address="A1" colspan="3">御見積書</cell>
<tr><td rowspan="2">佐藤</td><td>設計</td></tr>
<tr><td>試験</td></tr>
```

| 属性 | 決めること |
|---|---|
| `colspan` | 右に、何列つなげるか |
| `rowspan` | 下に、何行つなげるか |

表の中では、つなげた分だけ、後ろのセルがずれます。上の `試験` は、2列目に入ります。
